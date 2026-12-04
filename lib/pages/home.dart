import 'package:clothingapp/widgets/categories.dart';
import 'package:clothingapp/widgets/custom_app_bar.dart';
import 'package:clothingapp/widgets/image_slider.dart';
import 'package:clothingapp/widgets/product_grid.dart';
import 'package:clothingapp/widgets/search_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              CustomAppBar(),
              SizedBox(height: 20),
              CustomSearchBar(),
              SizedBox(height: 20),
              ImageSlider(
                currentSlide: currentIndex,
                onchange: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
              ),
              SizedBox(height: 20),
              Categories(),
              Row(
                children: [
                  Text(
                    'New Arrivals',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See All',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ProductGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
