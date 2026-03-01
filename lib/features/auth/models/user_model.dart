class UserModel{
  final String id ;
  final String name ;
  final String email ;
  final String password ;
  final String address ;
  final String token ;
  final String type;
  final List<Map<String, dynamic>> cart ;

  //<editor-fold desc="Data Methods">
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.address,
    required this.token,
    required this.type,
    required this.cart,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          email == other.email &&
          password == other.password &&
          address == other.address &&
          token == other.token &&
          type == other.type &&
          cart == other.cart);

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      email.hashCode ^
      password.hashCode ^
      address.hashCode ^
      token.hashCode ^
      type.hashCode ^
      cart.hashCode;

  @override
  String toString() {
    return 'UserModel{' +
        ' id: $id,' +
        ' name: $name,' +
        ' email: $email,' +
        ' password: $password,' +
        ' address: $address,' +
        ' token: $token,' +
        ' type: $type,' +
        ' cart: $cart,' +
        '}';
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? address,
    String? token,
    String? type,
    List<Map<String,dynamic>>? cart,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      address: address ?? this.address,
      token: token ?? this.token,
      type: type ?? this.type,
      cart: cart ?? this.cart,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': this.id,
      'name': this.name,
      'email': this.email,
      'password': this.password,
      'address': this.address,
      'token': this.token,
      'type': this.type,
      'cart': this.cart,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['_id']  ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      address: map['address'] ?? '',
      token: map['token'] ?? '',
      type: map['type'] ?? '',
      cart: List<Map<String,dynamic>>.from(map['cart'].map((x)=>Map<String,dynamic>.from(x)) ??  []),
    );
  }

  //</editor-fold>
}