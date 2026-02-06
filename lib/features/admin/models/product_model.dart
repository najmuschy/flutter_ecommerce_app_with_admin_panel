import 'dart:ffi';

import 'dart:ffi';

class ProductModel{
  final String name;
  final String description;
  final double price;
  final double quantity;
  final String category;
  final List<String> images;
  final String id ;

  //<editor-fold desc="Data Methods">
  const ProductModel({
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.category,
    required this.images,
    required this.id,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductModel &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          description == other.description &&
          price == other.price &&
          quantity == other.quantity &&
          category == other.category &&
          images == other.images &&
          id == other.id);

  @override
  int get hashCode =>
      name.hashCode ^
      description.hashCode ^
      price.hashCode ^
      quantity.hashCode ^
      category.hashCode ^
      images.hashCode ^
      id.hashCode;

  @override
  String toString() {
    return 'ProductModel{' +
        ' name: $name,' +
        ' description: $description,' +
        ' price: $price,' +
        ' quantity: $quantity,' +
        ' category: $category,' +
        ' images: $images,' +
        ' id: $id,' +
        '}';
  }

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
    );
  }

  //</editor-fold>
}