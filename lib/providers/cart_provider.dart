import 'package:flutter/material.dart';
import '../models/product.dart'; 

class CartItem {
  final String id;
  final String name;     
  final int quantity;
  final double price;    

  CartItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
  });
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  void addToCart(Product product) {
    if (_items.containsKey(product.id.toString())) {
      _items.update(product.id.toString(), (existing) => CartItem(
        id: existing.id,
        name: existing.name,
        price: existing.price,
        quantity: existing.quantity + 1,
      ));
    } else {
      _items.putIfAbsent(product.id.toString(), () => CartItem(
        id: product.id.toString(),
        name: product.name,
        price: product.price,
        quantity: 1,
      ));
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _items = {};
    notifyListeners();
  }
}