import 'package:flutter/material.dart';

// Models
import '/models/product.dart';

class Shop extends ChangeNotifier {
  // Products for sale
  final List<Product> _products = [
    Product(
      name: 'Product 1',
      price: 99.99,
      description: 'Item description...',
      imagePath: 'path/to/image1.png',
    ),
    Product(
      name: 'Product 2',
      price: 150,
      description: 'Item description...',
      imagePath: 'path/to/image2.png',
    ),
    Product(
      name: 'Product 3',
      price: 200,
      description: 'Item description...',
      imagePath: 'path/to/image3.png',
    ),
    Product(
      name: 'Product 4',
      price: 250,
      description: 'Item description...',
      imagePath: 'path/to/image4.png',
    ),
  ];

  // User's cart
  final List<Product> _cart = [];

  // Get products for sale
  List<Product> get products => _products;

  // Get User's cart
  List<Product> get cart => _cart;

  // Add product to cart
  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
  }

  // Remove product from cart
  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }
}
