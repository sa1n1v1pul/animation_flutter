import 'package:flutter/material.dart';

/// Model class for a milkshake item
class MilkshakeModel {
  final String image;
  final String name;
  final String price;
  final Color color;

  MilkshakeModel({
    required this.image,
    required this.name,
    required this.price,
    required this.color,
  });

  factory MilkshakeModel.fromJson(Map<String, dynamic> json) {
    return MilkshakeModel(
      image: json['image'] as String,
      name: json['name'] as String,
      price: json['price'] as String,
      color: Color(json['color'] as int),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'name': name,
      'price': price,
      'color': color.value,
    };
  }
}

