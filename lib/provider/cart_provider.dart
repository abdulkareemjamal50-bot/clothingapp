import 'package:clothingapp/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class  CartProvider extends ChangeNotifier {
  final List<ProductModel> _cartItems =[];

  List<ProductModel> get cartItem => _cartItems;

  void toggleFavorite(ProductModel product){
    if(_cartItems.contains(product)) {
      for (ProductModel element in _cartItems){
        element.quantity++;
      }
    }else{
      _cartItems.add(product);
    }
    notifyListeners();   
  }
  static CartProvider of(BuildContext context, {bool listen = true}){
    return Provider.of<CartProvider>(context, listen: listen);
  }
}