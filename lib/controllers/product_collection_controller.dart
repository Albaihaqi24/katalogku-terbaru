import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;
}

class ProductCollectionController extends ChangeNotifier {
  final Map<int, Product> _products = {};
  final Set<int> _favoriteIds = {};
  final Map<int, int> _cartQuantities = {};

  int get favoriteCount => _favoriteIds.length;

  int get cartCount =>
      _cartQuantities.values.fold(0, (total, quantity) => total + quantity);

  List<Product> get favoriteProducts => [
    for (final id in _favoriteIds) ?_products[id],
  ];

  List<CartLine> get cartLines => [
    for (final entry in _cartQuantities.entries)
      if (_products[entry.key] case final product?)
        CartLine(product: product, quantity: entry.value),
  ];

  double get cartTotal => cartLines.fold(
    0,
    (total, line) => total + line.product.priceInRupiah * line.quantity,
  );

  bool isFavorite(Product product) => _favoriteIds.contains(product.id);

  int quantityFor(Product product) => _cartQuantities[product.id] ?? 0;

  void updateProducts(Iterable<Product> products) {
    for (final product in products) {
      _products[product.id] = product;
    }

    final unavailable = _cartQuantities.keys.where((id) {
      final product = _products[id];
      return product == null || product.stock == 0;
    }).toList();
    for (final id in unavailable) {
      _cartQuantities.remove(id);
    }
    for (final id in _cartQuantities.keys.toList()) {
      final product = _products[id]!;
      if (_cartQuantities[id]! > product.stock) {
        _cartQuantities[id] = product.stock;
      }
    }
  }

  bool toggleFavorite(Product product) {
    _products[product.id] = product;
    final isFavorite = _favoriteIds.add(product.id);
    if (!isFavorite) _favoriteIds.remove(product.id);
    notifyListeners();
    return isFavorite;
  }

  bool addToCart(Product product) {
    _products[product.id] = product;
    final quantity = _cartQuantities[product.id] ?? 0;
    if (product.stock == 0 || quantity >= product.stock) return false;
    _cartQuantities[product.id] = quantity + 1;
    notifyListeners();
    return true;
  }

  void setCartQuantity(Product product, int quantity) {
    _products[product.id] = product;
    if (quantity <= 0 || product.stock == 0) {
      _cartQuantities.remove(product.id);
    } else {
      _cartQuantities[product.id] = quantity > product.stock
          ? product.stock
          : quantity;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    if (_cartQuantities.remove(product.id) != null) notifyListeners();
  }

  void clearCart() {
    if (_cartQuantities.isEmpty) return;
    _cartQuantities.clear();
    notifyListeners();
  }
}
