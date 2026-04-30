class CategoryModel {
  final String id;
  final String name;
  final String emoji;

  CategoryModel({required this.id, required this.name, required this.emoji});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      emoji: json['emoji'] as String,
    );
  }
}
