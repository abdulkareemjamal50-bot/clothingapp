import 'package:clothingapp/models/product_model.dart';
import 'package:clothingapp/pages/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;
  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context)=> ProductDetailScreen(product:product),
          ),
          );
      },
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 300,
            decoration: BoxDecoration(),
            child: Column(
              children: [
                Hero(
                  tag:product.image,
                  child: ClipRRect(
                    borderRadius:BorderRadiusGeometry.vertical(
                      top: Radius.circular(10),
                    ),
                    child: Image.asset(
                      product.image,
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(product.title, style: GoogleFonts.adventPro(fontSize: 16)),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text("\$${product.price.toString()}"),
                      Spacer(),
                      Row(
                        children: List.generate(
                          product.colors.length,
                          (index) => Container(
                            margin: EdgeInsets.only(left: 3),
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: product.colors[index],
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            child:Align(
              alignment: Alignment.topRight,
            )
            )
        ],
      ),
    );
  }
}
