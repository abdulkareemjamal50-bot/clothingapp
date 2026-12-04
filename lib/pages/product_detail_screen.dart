import 'package:clothingapp/core/colors.dart';
import 'package:clothingapp/models/product_model.dart';
import 'package:clothingapp/widgets/add_to_cart.dart';
import 'package:clothingapp/widgets/details_app_bar.dart';
import 'package:clothingapp/widgets/product_description.dart';
import 'package:clothingapp/widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});
  final ProductModel product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: AddToCart(product: widget.product),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DetailsAppBar(),
              ),
              SizedBox(height: 20),
              ProductImage(product: widget.product),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Text(
                      widget.product.title,
                      textAlign: TextAlign.left,
                      style: GoogleFonts.adventPro(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text('\$${widget.product.price}'),
                            Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: myColors.kprimaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.star, color: Colors.white),
                                  Text(widget.product.rate.toString()),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              '${widget.product.reviewCount}Reviews',
                              style: GoogleFonts.mukta(
                                color: Colors.black.withValues(alpha: 0.5),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Text(
                          'Seller: ${widget.product.seller}',
                          style: GoogleFonts.mukta(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: List.generate(
                  widget.product.colors.length,
                  (index) => Container(
                    margin: EdgeInsets.only(left: 5),
                    decoration: BoxDecoration(
                      color: widget.product.colors[index],
                      shape: BoxShape.circle,
                    ),
                    width: 30,
                    height: 30,
                  ),
                ),
              ),
              ProductDescription(product: widget.product),
            ],
          ),
        ),
      ),
    );
  }
}
