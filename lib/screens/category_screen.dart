import 'package:flutter/material.dart';

import '../controllers/product_collection_controller.dart';
import '../models/product.dart';
import '../utils/currency_formatter.dart';
import '../widgets/status_view.dart';
import 'product_detail_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({
    super.key,
    required this.products,
    required this.collection,
  });

  final List<Product> products;
  final ProductCollectionController collection;

  @override
  Widget build(BuildContext context) {
    final groups = <String, List<Product>>{};
    for (final product in products) {
      groups.putIfAbsent(product.category, () => []).add(product);
    }
    final categories = groups.keys.toList()
      ..sort(
        (a, b) => groups[a]!.first.categoryLabel.compareTo(
          groups[b]!.first.categoryLabel,
        ),
      );

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Produk')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: products.isEmpty
                ? const StatusView(
                    title: 'Belum ada kategori',
                    message: 'Kembali ke katalog untuk memuat produk.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: categories.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${products.length} produk dalam ${categories.length} kategori',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Pilih kategori untuk melihat produk dari katalog. Ketuk produk untuk membuka detailnya.',
                              ),
                              const SizedBox(height: 8),
                              Text(
                                CurrencyFormatter.conversionNote,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        );
                      }
                      final category = categories[index - 1];
                      final items = groups[category]!;
                      final stock = items.fold<int>(
                        0,
                        (total, product) => total + product.stock,
                      );
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: ExpansionTile(
                          key: PageStorageKey(category),
                          leading: const Icon(Icons.category_outlined),
                          title: Text(items.first.categoryLabel),
                          subtitle: Text(
                            '${items.length} produk · Total stok $stock',
                          ),
                          children: [
                            for (final product in items)
                              ListTile(
                                title: Text(product.title),
                                subtitle: Text(
                                  '${product.formattedPrice} · Stok ${product.stock}',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => ProductDetailScreen(
                                      product: product,
                                      collection: collection,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
