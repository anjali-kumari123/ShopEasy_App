

import 'product_model.dart';

class WishlistModel {
  ProductModel product;

  WishlistModel({
    required this.product,
  });

  Map<String, dynamic> toJson() {
    return {
      "product": product.toJson(),
    };
  }

  factory WishlistModel.fromJson(Map<String, dynamic> json) {
    return WishlistModel(
      product: ProductModel.fromJson(json["product"]),
    );
  }
}