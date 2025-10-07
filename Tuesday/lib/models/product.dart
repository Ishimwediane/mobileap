import 'package:flutter/material.dart';

class Product {
  final String name;
  final String description;
  final double price;
  final String size;
  final String image;
  final Color backgroundColor;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.size,
    required this.image,
    required this.backgroundColor,
  });
}
