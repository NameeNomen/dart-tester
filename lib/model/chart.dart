// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';

// class Charts {
//   final int id;
//   final int userId;
//   final String products;
//   Charts({
//     required this.id,
//     required this.userId,
//     required this.products,
//   });

//   Charts copyWith({
//     int? id,
//     int? userId,
//     String? products,
//   }) {
//     return Charts(
//       id: id ?? this.id,
//       userId: userId ?? this.userId,
//       products: products ?? this.products,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'id': id,
//       'userId': userId,
//       'products': products,
//     };
//   }

//   factory Charts.fromMap(Map<String, dynamic> map) {
//     return Charts(
//       id: map['id'] as int,
//       userId: map['userId'] as int,
//       products: map['products'] as String,
//     );
//   }

//   // String toJson() => json.encode(toMap());

//   // factory Charts.fromJson(String source) => Charts.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() => 'Charts(id: $id, userId: $userId, products: $products)';

//   @override
//   bool operator ==(covariant Charts other) {
//     if (identical(this, other)) return true;
  
//     return 
//       other.id == id &&
//       other.userId == userId &&
//       other.products == products;
//   }

//   @override
//   int get hashCode => id.hashCode ^ userId.hashCode ^ products.hashCode;
// }
