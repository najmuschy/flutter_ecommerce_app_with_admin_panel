import 'dart:ffi';

import 'dart:ffi';

import 'package:amazon_clone/features/product/models/product_rating_model.dart';

class ProductModel{
  final String name;
  final String description;
  final double price;
  final double quantity;
  final String category;
  final List<String> images;
  final String id ;
  final List<ProductRatingModel> ratings;

  //<editor-fold desc="Data Methods">
  const ProductModel({
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.category,
    required this.images,
    required this.id,
    required this.ratings
  });




  ProductModel copyWith({
    String? name,
    String? description,
    double? price,
    double? quantity,
    String? category,
    List<String>? images,
    String? id,
  }) {
    return ProductModel(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      images: images ?? this.images,
      id: id ?? this.id,
      ratings: ratings,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': this.name,
      'description': this.description,
      'price': this.price,
      'quantity': this.quantity,
      'category': this.category,
      'images': this.images,
      '_id': this.id,
      'ratings': this.ratings.map((e) => e.toMap()).toList(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['_id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      quantity: (map['quantity'] as num).toDouble(),
      category: map['category'] as String,
      images: List<String>.from((map['images'] as List<dynamic>)),
      ratings: map['ratings']!=null? List<ProductRatingModel>.from((map['ratings'] as List<dynamic>).map((x)=>ProductRatingModel.fromMap(x))): [],
    );
  }

  //</editor-fold>
}