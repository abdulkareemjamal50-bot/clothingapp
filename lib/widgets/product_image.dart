import 'package:clothingapp/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key,required this.product });
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 300,
        child: Hero(
          tag: product.image,
          child: Image.asset(product.image,
          width: double.infinity,
          fit: BoxFit.cover,
          ),
        ),
    );
  }
}