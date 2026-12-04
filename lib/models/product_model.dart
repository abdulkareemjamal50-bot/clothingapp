import 'package:flutter/material.dart';

class ProductModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final int reviewCount;
  final String seller;
  final double price;
  final List<Color> colors;
  final String category;
  final double rate;
  int quantity;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.reviewCount,
    required this.seller,
    required this.price,
    required this.colors,
    required this.category,
    required this.rate,
    required this.quantity,
  });
}

final List<ProductModel> products = [
   ProductModel(
    id: 'prod_001',
    title: 'Infant Cotton Onesie Set',
    description:
        'Soft 100% organic cotton onesie set designed for sensitive skin.',
    image: 'assets/images/baby wears.jpg.jpeg',
    reviewCount: 94,
    seller: 'TinyTots Store',
    price: 24.99,
    colors: [Colors.pink, Colors.blue, Colors.yellow],
    category: 'Baby wears',
    rate: 4.7,
    quantity: 1,
  ),
   ProductModel(
    id: 'prod_002',
    title: 'Floral Summer Dress',
    description:
        'Lightweight breathable floral dress perfect for warm sunny days.',
    image: 'assets/images/female wears.jpeg',
    reviewCount: 210,
    seller: 'Elegance Boutique',
    price: 49.99,
    colors: [Colors.red, Colors.purple, Colors.orange],
    category: 'Female wears',
    rate: 4.9,
    quantity: 1,
  ),
   ProductModel(
    id: 'prod_003',
    title: 'Classic Denim Jacket',
    description: 'Durable cotton denim jacket featuring chest pockets and button closures.',
    image: 'assets/images/male wears.jpeg',
    reviewCount: 156,
    seller: 'Urban Denim Co.',
    price: 65.00,
    colors: [Colors.blue, Colors.black, Colors.grey],
    category: 'Male wears',
    rate: 4.6,
    quantity: 1,
  ),
   ProductModel(
    id: 'prod_004',
    title: '18K Gold Plated Necklace',
    description:
        'Minimalist elegant gold chain necklace suitable for daily wear.',
    image: 'assets/images/jewelry.jpg.jpeg',
    reviewCount: 88,
    seller: 'Luxe Jewelry',
    price: 89.99,
    colors: [Colors.amber, Colors.grey],
    category: 'Jewelry',
    rate: 4.8,
    quantity: 1,
  ),
   ProductModel(
    id: 'prod_005',
    title: 'Midnight Floral Eau De Parfum',
    description: 'Long-lasting floral and woody fragrance in a 100ml glass spray bottle.',
    image: 'assets/images/scents.jpeg',
    reviewCount: 312,
    seller: 'Aroma Essence',
    price: 75.50,
    colors: [Colors.deepPurple, Colors.indigo],
    category: 'Scents',
    rate: 4.9,
    quantity: 1,
  ),
   ProductModel(
    id: 'prod_006',
    title: 'Lightweight Running Sneakers',
    description:
        'Cushioned sole athletic shoes designed for comfort and performance.',
    image: 'assets/images/shoes.jpg.jpeg',
    reviewCount: 180,
    seller: 'Stride Athletics',
    price: 110.00,
    colors: [Colors.black, Colors.white, Colors.redAccent],
    category: 'Shoes',
    rate: 4.5,
    quantity: 1,
  ),
];
