import 'package:flutter/material.dart';
import 'package:my_projext/models/cart_item.dart';
import 'package:my_projext/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  // Add product to cart
  void addToCart(ProductModel product) {
    int index = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(
        CartItem(
          product: product,
          quantity: 1,
        ),
      );
    }

    notifyListeners();
  }

  // Increase quantity
  void increment(ProductModel product) {
    int index = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _cartItems[index].quantity++;
      notifyListeners();
    }
  }

  // Decrease quantity
  void decrement(ProductModel product) {
    int index = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }

      notifyListeners();
    }
  }

  // Check whether product is already in cart
  bool isInCart(ProductModel product) {
    return _cartItems.any(
      (item) => item.product.id == product.id,
    );
  }

  // Get quantity of a particular product
  int getQuantity(ProductModel product) {
    int index = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) {
      return 0;
    }

    return _cartItems[index].quantity;
  }

  // Total items
  int get totalItems {
    int total = 0;

    for (var item in _cartItems) {
      total += item.quantity;
    }

    return total;
  }

  // Total price
  int get totalPrice {
    int total = 0;

    for (var item in _cartItems) {
      total += item.totalPrice;
    }

    return total;
  }

  // Clear cart
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}