import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String color;
  final int price;
  final int quantity;
  final String imageSrc;
  final String imageAlt;

  const Product({
    required this.id,
    required this.name,
    required this.color,
    required this.price,
    required this.quantity,
    required this.imageSrc,
    required this.imageAlt,
  });

  String get imageUrl =>
      'https://ecomm.gatling.io/assets/images/$imageSrc';

  String get formattedPrice => '\$$price';

  @override
  List<Object> get props =>
      [id, name, color, price, quantity, imageSrc, imageAlt];
}
