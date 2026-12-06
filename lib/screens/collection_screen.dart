import 'package:flutter/material.dart';

import '../controllers/product_collection_controller.dart';
import '../models/product.dart';
import '../utils/currency_formatter.dart';
import '../widgets/product_image.dart';
import 'product_detail_screen.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({
    super.key,
    required this.collection,
    required this.onBrowse,
  });

  final ProductCollectionController collection;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Favorit & Keranjang',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.favorite_outline), text: 'Favorit'),
              Tab(icon: Icon(Icons.shopping_bag_outlined), text: 'Keranjang'),
            ],
          ),
        ),
        body: AnimatedBuilder(
          animation: collection,
          builder: (context, _) => TabBarView(
            children: [_buildFavorites(context), _buildCart(context)],
          ),
        ),
      ),
    );
  }

  Widget _buildFavorites(BuildContext context) {
    final products = collection.favoriteProducts;
    if (products.isEmpty) {
      return _EmptyCollection(
        icon: Icons.favorite_border_rounded,
        title: 'Belum ada produk favorit',
        message: 'Tekan ikon hati pada produk untuk menyimpannya di sini.',
        onBrowse: onBrowse,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _CollectionProductCard(
          product: product,
          onTap: () => _openDetail(context, product),
          trailing: IconButton(
            tooltip: 'Hapus dari favorit',
            onPressed: () {
              collection.toggleFavorite(product);
              _showMessage(context, 'Dihapus dari favorit.');
            },
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
          ),
        );
      },
    );
  }

  Widget _buildCart(BuildContext context) {
    final lines = collection.cartLines;
    if (lines.isEmpty) {
      return _EmptyCollection(
        icon: Icons.shopping_bag_outlined,
        title: 'Keranjang masih kosong',
        message: 'Tambahkan produk dari katalog untuk mulai mengisi keranjang.',
        onBrowse: onBrowse,
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: lines.length,
            itemBuilder: (context, index) {
              final line = lines[index];
              return _CollectionProductCard(
                product: line.product,
                onTap: () => _openDetail(context, line.product),
                trailing: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Hapus dari keranjang',
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        collection.removeFromCart(line.product);
                        _showMessage(context, 'Produk dihapus dari keranjang.');
                      },
                      icon: const Icon(Icons.delete_outline),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Kurangi jumlah',
                          visualDensity: VisualDensity.compact,
                          onPressed: () => collection.setCartQuantity(
                            line.product,
                            line.quantity - 1,
                          ),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${line.quantity}'),
                        IconButton(
                          tooltip: 'Tambah jumlah',
                          visualDensity: VisualDensity.compact,
                          onPressed: line.quantity >= line.product.stock
                              ? null
                              : () => collection.setCartQuantity(
                                  line.product,
                                  line.quantity + 1,
                                ),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
                subtitle:
                    '${line.product.formattedPrice}  ·  Jumlah ${line.quantity}',
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                top: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${collection.cartCount} barang',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      CurrencyFormatter.rupiah(collection.cartTotal),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                FilledButton.icon(
                  onPressed: () {
                    if (collection.cartCount == 0) return;
                    collection.clearCart();
                    _showMessage(context, 'Berhasil di-checkout');
                  },
                  icon: const Icon(Icons.shopping_cart_checkout),
                  label: const Text('Checkout'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openDetail(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ProductDetailScreen(product: product, collection: collection),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _CollectionProductCard extends StatelessWidget {
  const _CollectionProductCard({
    required this.product,
    required this.onTap,
    required this.trailing,
    this.subtitle,
  });

  final Product product;
  final VoidCallback onTap;
  final Widget trailing;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox.square(
                  dimension: 68,
                  child: ProductImage(
                    url: product.thumbnail,
                    label: product.title,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle ?? product.formattedPrice,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCollection extends StatelessWidget {
  const _EmptyCollection({
    required this.icon,
    required this.title,
    required this.message,
    required this.onBrowse,
  });

  final IconData icon;
  final String title;
  final String message;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onBrowse,
              icon: const Icon(Icons.storefront_outlined),
              label: const Text('Jelajahi katalog'),
            ),
          ],
        ),
      ),
    );
  }
}
