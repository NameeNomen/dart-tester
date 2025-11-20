// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'cartitem.dart';
import 'package:collection/collection.dart';

class Cart {
  final int id;
  final int userId;
  final List<CartItem> products;
  Cart({
    required this.id,
    required this.userId,
    required this.products,
  });

  Cart copyWith({
    int? id,
    int? userId,
    List<CartItem>? products,
  }) {
    return Cart(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      products: products ?? this.products,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'products': products.map((x) => x.toMap()).toList(),
    };
  }

  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['id'] as int,
      userId: map['userId'] as int,
      products: List<CartItem>.from((map['products'] as List).
  map<CartItem>((x) => CartItem.fromMap(x as Map<String,dynamic>),),),
    );
  }

//   factory Cart.fromMap(Map<String, dynamic> map) {
//   return Cart(
//     id: map['id'] ?? 0,
//     userId: map['userId'] ?? 0,
//     products: (map['products'] as List)
//         .map((item) => CartItem.fromMap(item))
//         .toList(),
//   );
// }


  // String toJson() => json.encode(toMap());

  // factory Cart.fromJson(String source) => Cart.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Cart(id: $id, userId: $userId, products: $products)';

  @override
  bool operator ==(covariant Cart other) {
    if (identical(this, other)) return true;
    final listEquals = const DeepCollectionEquality().equals;
  
    return 
      other.id == id &&
      other.userId == userId &&
      listEquals(other.products, products);
  }

  @override
  int get hashCode => id.hashCode ^ userId.hashCode ^ products.hashCode;
}
