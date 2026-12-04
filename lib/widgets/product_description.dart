import 'package:clothingapp/core/colors.dart';
import 'package:clothingapp/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDescription extends StatelessWidget {
  final ProductModel product;
  const ProductDescription({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: myColors.kprimaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('Description', style: GoogleFonts.mukta()),
              ),
              Text('Specialization'),
              Text('Description'),
            ],
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: product.description,
                  style: GoogleFonts.mukta(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
