import 'package:flutter/material.dart';

import '../controllers/product_collection_controller.dart';
import '../models/product.dart';
import '../utils/currency_formatter.dart';
import '../widgets/product_image.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.collection,
  });

  final Product product;
  final ProductCollectionController collection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail produk')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 1.25,
                  child: ProductImage(
                    url: product.thumbnail,
                    label: product.title,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: Chip(label: Text(product.categoryLabel)),
              ),
              const SizedBox(height: 8),
              Text(
                product.title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.brand,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                product.formattedPrice,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.star_rounded, size: 20),
                    label: Text('Nilai ${product.formattedRating} / 5'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.inventory_2_outlined, size: 18),
                    label: Text(
                      product.stock > 0
                          ? 'Tersedia ${product.stock} unit'
                          : 'Stok habis',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              Text('Tentang produk', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              Text(
                product.description,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
              ),
              const SizedBox(height: 28),
              Text(
                '${CurrencyFormatter.conversionNote} '
                'Data contoh dari DummyJSON.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: collection,
                builder: (context, _) => Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        final isFavorite = collection.toggleFavorite(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isFavorite
                                  ? 'Produk ditambahkan ke favorit.'
                                  : 'Produk dihapus dari favorit.',
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        collection.isFavorite(product)
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      label: Text(
                        collection.isFavorite(product)
                            ? 'Hapus dari favorit'
                            : 'Simpan ke favorit',
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: product.stock == 0
                          ? null
                          : () {
                              final added = collection.addToCart(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    added
                                        ? 'Produk ditambahkan ke keranjang.'
                                        : 'Jumlah di keranjang sudah mencapai stok.',
                                  ),
                                ),
                              );
                            },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: Text(
                        product.stock == 0
                            ? 'Stok habis'
                            : 'Tambah ke keranjang'
                                  '${collection.quantityFor(product) > 0 ? ' (${collection.quantityFor(product)})' : ''}',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
