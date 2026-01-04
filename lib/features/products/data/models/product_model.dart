import 'package:app_delivery/features/products/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required String id,
    required String name,
    required String description,
    required double price,
    double? discountPrice,
    required String categoryId,
    String? image,
    double rating = 0.0,
    int reviews = 0,
    bool inStock = true,
    int? quantity,
  }) : super(
    id: id,
    name: name,
    description: description,
    price: price,
    discountPrice: discountPrice,
    categoryId: categoryId,
    image: image,
    rating: rating,
    reviews: reviews,
    inStock: inStock,
    quantity: quantity,
  );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      discountPrice: json['discountPrice']?.toDouble(),
      categoryId: json['categoryId'] ?? '',
      image: json['image'],
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? 0,
      inStock: json['inStock'] ?? true,
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPrice': discountPrice,
      'categoryId': categoryId,
      'image': image,
      'rating': rating,
      'reviews': reviews,
      'inStock': inStock,
      'quantity': quantity,
    };
  }
}

class CategoryModel extends Category {
  CategoryModel({
    required String id,
    required String name,
    String? image,
  }) : super(id: id, name: name, image: image);

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
    };
  }
}
