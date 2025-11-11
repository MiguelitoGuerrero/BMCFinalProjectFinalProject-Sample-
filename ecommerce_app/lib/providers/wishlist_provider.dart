import 'package:flutter/material.dart';

class WishlistProvider with ChangeNotifier {
  // Map of productId -> productData
  final Map<String, Map<String, dynamic>> _wishlistItems = {};

  Map<String, Map<String, dynamic>> get items => Map.unmodifiable(_wishlistItems);

  bool isInWishlist(String productId) => _wishlistItems.containsKey(productId);

  void toggleWishlist(String productId, Map<String, dynamic> productData) {
    if (_wishlistItems.containsKey(productId)) {
      _wishlistItems.remove(productId);
    } else {
      _wishlistItems[productId] = productData;
    }
    notifyListeners();
  }
}


