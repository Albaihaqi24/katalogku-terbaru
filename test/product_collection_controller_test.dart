import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_flutter/controllers/product_collection_controller.dart';
import 'package:tugas_flutter/models/product.dart';

Product product({int stock = 2, num price = 10}) => Product.fromJson({
  'id': 1,
  'title': 'Produk contoh',
  'price': price,
  'stock': stock,
});

void main() {
  test('Favorit dapat ditambah dan dihapus', () {
    final collection = ProductCollectionController();
    addTearDown(collection.dispose);
    final item = product();

    expect(collection.toggleFavorite(item), isTrue);
    expect(collection.favoriteProducts, [item]);
    expect(collection.toggleFavorite(item), isFalse);
    expect(collection.favoriteProducts, isEmpty);
  });

  test('Keranjang membatasi jumlah sesuai stok dan menghitung total', () {
    final collection = ProductCollectionController();
    addTearDown(collection.dispose);
    final item = product(stock: 2);

    expect(collection.addToCart(item), isTrue);
    expect(collection.addToCart(item), isTrue);
    expect(collection.addToCart(item), isFalse);
    expect(collection.cartCount, 2);
    expect(collection.cartTotal, 32000);

    collection.setCartQuantity(item, 1);
    expect(collection.cartCount, 1);
    collection.setCartQuantity(item, 0);
    expect(collection.cartLines, isEmpty);
  });

  test('Stok terbaru membatasi ulang jumlah keranjang', () {
    final collection = ProductCollectionController();
    addTearDown(collection.dispose);
    final item = product(stock: 3);
    collection.setCartQuantity(item, 3);

    collection.updateProducts([product(stock: 1)]);

    expect(collection.cartLines.single.quantity, 1);
  });

  test('Checkout mengosongkan keranjang tanpa menghapus favorit', () {
    final collection = ProductCollectionController();
    addTearDown(collection.dispose);
    final item = product();
    collection.toggleFavorite(item);
    collection.setCartQuantity(item, 2);
    var notifications = 0;
    collection.addListener(() => notifications++);

    collection.clearCart();

    expect(collection.cartLines, isEmpty);
    expect(collection.cartCount, 0);
    expect(collection.cartTotal, 0);
    expect(collection.quantityFor(item), 0);
    expect(collection.favoriteProducts, [item]);
    expect(notifications, 1);
    collection.clearCart();
    expect(notifications, 1);
    expect(collection.addToCart(item), isTrue);
  });
}
