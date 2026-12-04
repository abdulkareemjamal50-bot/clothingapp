import 'package:clothingapp/widgets/bottom_nav_bar.dart';
import 'package:clothingapp/widgets/custom_scroll.dart';
import 'package:clothingapp/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (context) => CartProvider()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            scrollBehavior: MyCustomScrollBehavior(),
            home: Scaffold(bottomNavigationBar: CustomNav()),
          ),
        );
      },
    );
  }
}
