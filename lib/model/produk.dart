// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Produk {
  // 1. Definisikan variable yang dibutuhkan
  // 2. Set ke final supaya tidak dapat dirubah setelah dibuat
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String image;
  Produk({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
  });

  Produk copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? category,
    String? image,
  }) {
    return Produk(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
    };
  }

  factory Produk.fromMap(Map<String, dynamic> map) {
    return Produk(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      category: map['category'] as String,
      image: map['image'] as String,
    );
  }

  // String toJson() => json.encode(toMap());

  // factory Produk.fromJson(String source) => Produk.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Produk(id: $id, title: $title, description: $description, price: $price, category: $category, image: $image)';
  }

  @override
  bool operator ==(covariant Produk other) {
    if (identical(this, other)) return true;
  
    return 
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.price == price &&
      other.category == category &&
      other.image == image;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      price.hashCode ^
      category.hashCode ^
      image.hashCode;
  }
}
