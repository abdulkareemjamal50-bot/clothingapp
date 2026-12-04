import 'package:clothingapp/core/colors.dart';
import 'package:clothingapp/pages/home.dart';
import 'package:clothingapp/provider/cart_provider.dart';
import 'package:clothingapp/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = CartProvider.of(context);
    final cartItems = provider.cartItem;
    return Scaffold(
      backgroundColor: myColors.kbackgroundColor.withValues(alpha: 0.4),
      body: Padding(
        padding: EdgeInsets.only(left: 8.0, right: 8.0, top: 50.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: myColors.kbackgroundColor,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => CustomNav()),
                        );
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                  ),
                  Text(
                    "My Cart",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return ListTile(
                      title: Text(item.title),
                      subtitle: Text("\$${item.price.toStringAsFixed(2)}"),
                      trailing: Text("x${item.quantity}"),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
