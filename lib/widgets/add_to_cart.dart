
import 'package:clothingapp/core/colors.dart';
import 'package:clothingapp/models/product_model.dart';
import 'package:clothingapp/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddToCart extends StatefulWidget {
  const AddToCart({super.key, required this.product});

  final ProductModel product;

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  int currentCart = 1;

  @override
  Widget build(BuildContext context) {
    final provider = CartProvider.of(context);

    return Container(
      height: 60.h,
      margin: EdgeInsets.only(left: 30.w, right: 10.w),
      padding: EdgeInsets.all(5.r),
      decoration: BoxDecoration(
        color: myColors.kSecondaryColor,
        borderRadius: BorderRadius.circular(35.r),
      ),
      child: Row(
        children: [
         
          Container(
            height: 45.h,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 1.2,
              ),
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Minus button
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (currentCart > 1) {
                        currentCart--;
                      }
                    });
                  },
                  icon: const Icon(
                    Icons.remove,
                    color: Colors.white,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(
                    minWidth: 30.w,
                    minHeight: 35.h,
                  ),
                ),

                SizedBox(width: 10.w),

                
                Text(
                  currentCart.toString(),
                  style: GoogleFonts.mukta(
                    color: Colors.white,
                    fontSize: 16.sp,
                  ),
                ),

                SizedBox(width: 10.w),

              
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentCart++;
                    });
                  },
                  icon: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(
                    minWidth: 30.w,
                    minHeight: 35.h,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          ElevatedButton(
            onPressed: () {
              provider.toggleFavorite(widget.product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '$currentCart item(s) selected',
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: myColors.kprimaryColor,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: EdgeInsets.symmetric(
                horizontal: 18.w,
                vertical: 12.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
              ),
            ),
            child: Text(
              'Add to cart',
              style: GoogleFonts.mukta(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
