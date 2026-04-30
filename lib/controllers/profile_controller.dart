import 'dart:io';
import 'package:bee_basket_cx/controllers/nav_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bee_basket_cx/models/address_model.dart';
import 'package:bee_basket_cx/models/profile_model.dart';

class ProfileController extends GetxController {
  final _supabase = Supabase.instance.client;

  final Rx<ProfileModel?> profile = Rx<ProfileModel?>(null);
  final RxList<AddressModel> addresses = <AddressModel>[].obs;
  final RxBool isLoadingProfile = false.obs;
  final RxBool isLoadingAddresses = false.obs;
  final RxBool isSaving = false.obs;
  final RxBool isUploadingAvatar = false.obs;

  String get userEmail => _supabase.auth.currentUser?.email ?? '';

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
    fetchAddresses();
  }

  // ── Fetch Profile ──
  Future<void> fetchProfile() async {
    try {
      isLoadingProfile(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();

      profile.value = ProfileModel.fromJson(response);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile');
    } finally {
      isLoadingProfile(false);
    }
  }

  // ── Update Profile ──
  Future<bool> updateProfile({
    required String fullName,
    required String phone,
  }) async {
    try {
      isSaving(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return false;

      await _supabase.from('profiles').upsert({
        'id': userId,
        'full_name': fullName,
        'phone': phone,
      });

      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay

      profile.value = profile.value?.copyWith(fullName: fullName, phone: phone);

      Get.snackbar(
        '✅ Profile Updated',
        'Your profile has been saved',
        snackPosition: SnackPosition.BOTTOM,
      );
      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile');
      return false;
    } finally {
      isSaving(false);
    }
  }

  // ── Upload Avatar ──
  Future<void> pickAndUploadAvatar() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );
      if (picked == null) return;

      isUploadingAvatar(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final file = File(picked.path);
      final fileName = 'avatar_$userId.jpg';

      await _supabase.storage
          .from('avatars')
          .upload(fileName, file, fileOptions: const FileOptions(upsert: true));

      final publicUrl = _supabase.storage
          .from('avatars')
          .getPublicUrl(fileName);

      await _supabase
          .from('profiles')
          .update({'avatar_url': publicUrl})
          .eq('id', userId);

      profile.value = profile.value?.copyWith(avatarUrl: publicUrl);

      Get.snackbar(
        '✅ Avatar Updated',
        'Profile photo updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to upload photo');
      print("Error uploading avatar: $e");
    } finally {
      isUploadingAvatar(false);
    }
  }

  // ── Fetch Addresses ──
  Future<void> fetchAddresses() async {
    try {
      isLoadingAddresses(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('addresses')
          .select()
          .eq('user_id', userId)
          .order('is_default', ascending: false)
          .order('created_at');

      addresses.value = (response as List)
          .map((e) => AddressModel.fromJson(e))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load addresses');
    } finally {
      isLoadingAddresses(false);
    }
  }

  // ── Add Address ──
  Future<bool> addAddress({
    required String label,
    required String fullName,
    required String phone,
    required String addressLine,
    required String city,
    required String state,
    required String pincode,
    required bool isDefault,
  }) async {
    try {
      isSaving(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return false;

      // If new address is default, unset others first
      if (isDefault) await _unsetDefaultAddresses();

      await _supabase.from('addresses').insert({
        'user_id': userId,
        'label': label,
        'full_name': fullName,
        'phone': phone,
        'address_line': addressLine,
        'city': city,
        'state': state,
        'pincode': pincode,
        'is_default': isDefault,
      });

      await fetchAddresses();
      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to add address');
      return false;
    } finally {
      isSaving(false);
    }
  }

  // ── Update Address ──
  Future<bool> updateAddress({
    required String addressId,
    required String label,
    required String fullName,
    required String phone,
    required String addressLine,
    required String city,
    required String state,
    required String pincode,
    required bool isDefault,
  }) async {
    try {
      isSaving(true);

      if (isDefault) await _unsetDefaultAddresses();

      await _supabase
          .from('addresses')
          .update({
            'label': label,
            'full_name': fullName,
            'phone': phone,
            'address_line': addressLine,
            'city': city,
            'state': state,
            'pincode': pincode,
            'is_default': isDefault,
          })
          .eq('id', addressId);

      await fetchAddresses();
      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update address');
      return false;
    } finally {
      isSaving(false);
    }
  }

  // ── Delete Address ──
  Future<void> deleteAddress(String addressId) async {
    try {
      await _supabase.from('addresses').delete().eq('id', addressId);
      addresses.removeWhere((a) => a.id == addressId);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete address');
    }
  }

  // ── Set Default Address ──
  Future<void> setDefaultAddress(String addressId) async {
    try {
      await _unsetDefaultAddresses();
      await _supabase
          .from('addresses')
          .update({'is_default': true})
          .eq('id', addressId);
      await fetchAddresses();
    } catch (e) {
      Get.snackbar('Error', 'Failed to set default address');
    }
  }

  Future<void> _unsetDefaultAddresses() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;
    await _supabase
        .from('addresses')
        .update({'is_default': false})
        .eq('user_id', userId);
  }

  // ── Sign Out ──
  Future<void> signOut() async {
    await _supabase.auth.signOut();
    // Delete all cached controllers so new login loads fresh data
    Get.delete<ProfileController>(force: true);
    Get.delete<NavController>(force: true);
    Get.offAllNamed('/login');
  }
}
