import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.color,
    required super.price,
    required super.quantity,
    required super.imageSrc,
    required super.imageAlt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String,
      color: json['color'] as String,
      price: json['price'] as int,
      quantity: json['quantity'] as int? ?? 1,
      imageSrc: json['imageSrc'] as String,
      imageAlt: json['imageAlt'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'price': price,
      'quantity': quantity,
      'imageSrc': imageSrc,
      'imageAlt': imageAlt,
    };
  }
}
