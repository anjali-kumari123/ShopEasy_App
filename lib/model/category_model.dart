class CategoryModel {
  final String categoryName;

  CategoryModel({
    required this.categoryName,
  });

  factory CategoryModel.fromJson(dynamic json) {
    return CategoryModel(
      categoryName: json.toString(),
    );
  }
}