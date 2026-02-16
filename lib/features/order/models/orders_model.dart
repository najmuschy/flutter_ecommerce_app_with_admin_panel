import 'package:amazon_clone/features/product/models/product_model.dart';

class OrdersModel{
  final String id;
  final String userId;
  final List<ProductModel> products;
  final List<int> quantity;
  final double totalPrice;
  final String address;
  final int orderedAt;
  final int status ;

  //<editor-fold desc="Data Methods">
  const OrdersModel({
    required this.id,
    required this.userId,
    required this.products,
    required this.quantity,
    required this.totalPrice,
    required this.address,
    required this.orderedAt,
    required this.status,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrdersModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          userId == other.userId &&
          products == other.products &&
          quantity == other.quantity &&
          totalPrice == other.totalPrice &&
          address == other.address &&
          orderedAt == other.orderedAt &&
          status == other.status);

  @override
  int get hashCode =>
      id.hashCode ^
      userId.hashCode ^
      products.hashCode ^
      quantity.hashCode ^
      totalPrice.hashCode ^
      address.hashCode ^
      orderedAt.hashCode ^
      status.hashCode;

  @override
  String toString() {
    return 'OrdersModel{' +
        ' id: $id,' +
        ' userId: $userId,' +
        ' products: $products,' +
        ' quantity: $quantity,' +
        ' totalPrice: $totalPrice,' +
        ' address: $address,' +
        ' orderedAt: $orderedAt,' +
        ' status: $status,' +
        '}';
  }

  OrdersModel copyWith({
    String? id,
    String? userId,
    List<ProductModel>? products,
    List<int>? quantity,
    double? totalPrice,
    String? address,
    int? orderedAt,
    int? status,
  }) {
    return OrdersModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      products: products ?? this.products,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      address: address ?? this.address,
      orderedAt: orderedAt ?? this.orderedAt,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': this.id,
      'userId': this.userId,
      'products': this.products,
      'quantity': this.quantity,
      'totalPrice': this.totalPrice,
      'address': this.address,
      'orderedAt': this.orderedAt,
      'status': this.status,
    };
  }

  factory OrdersModel.fromMap(Map<String, dynamic> map) {
    List<ProductModel> products = [];
    List<int> quantity = [];
    for(Map<String,dynamic> item in map['products']){
      quantity.add(item['quantity']?? 0);
    }
    for(Map<String, dynamic> item in map['products']){
      products.add(ProductModel.fromMap(item['product']??{}));
    }

    return OrdersModel(
      id: map['_id'] ?? '',
      userId: map['userId'] ?? '',
      products: products,
      quantity: quantity,
      totalPrice: (map['totalPrice'] as num).toDouble(),
      address: map['address'] ?? '',
      orderedAt: map['orderedAt'] ?? 0,
      status: map['status'] ?? 0 ,
    );
  }

  //</editor-fold>
}