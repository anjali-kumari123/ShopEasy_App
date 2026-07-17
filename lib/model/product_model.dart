class ProductModel {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  double rating;
  int ratingCount;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price: (json["price"] as num).toDouble(),
      description: json["description"],
      category: json["category"],
      image: json["image"],
      rating: (json["rating"]["rate"] as num).toDouble(),
      ratingCount: json["rating"]["count"],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "price": price,
      "description": description,
      "category": category,
      "image": image,
      "rating": {
        "rate": rating,
        "count": ratingCount,
      }
    };
  }
}