import 'package:flutter/material.dart';
import '../models/product.dart';

final List<Product> products = [
  Product(
    name: 'Double Chocolate Chip\nFrappuccino',
    description:
        'Rich mocha-flavored sauce meets up with chocolaty chips, milk and ice. Topped off with whipped vanilla topping and mocha drizzle for a real party in your mouth. A coffee-free Delight!',
    price: 11.0,
    size: '345ml',
    image: '🥤',
    backgroundColor: const Color(0xFF00704A),
  ),
  Product(
    name: 'Caramel Macchiato\nFrappuccino',
    description:
        'Freshly steamed milk with vanilla-flavored syrup marked with espresso and topped with a caramel drizzle for an oh-so-sweet finish.',
    price: 12.5,
    size: '355ml',
    image: '☕',
    backgroundColor: const Color(0xFF00704A),
  ),
  Product(
    name: 'Vanilla Bean\nFrappuccino',
    description:
        'A creamy blend of vanilla bean, milk and ice topped with whipped cream takes you on a trip to your happy place.',
    price: 10.0,
    size: '340ml',
    image: '🧋',
    backgroundColor: const Color(0xFF00704A),
  ),
  Product(
    name: 'Strawberry\nFrappuccino',
    description:
        'Summer\'s favorite berry is the star of this delicious Frappuccino blended beverage. A blend of ice, milk and strawberry flavoring.',
    price: 11.5,
    size: '350ml',
    image: '/assets/1.jpg',
    backgroundColor: const Color(0xFF00704A),
  ),
];
