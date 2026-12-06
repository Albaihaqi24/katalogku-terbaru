import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:tugas_flutter/controllers/product_collection_controller.dart';
import 'package:tugas_flutter/screens/category_screen.dart';

import 'widget_test.dart' show openHome, productsResponse;

void main() {
  testWidgets('Menu kategori memakai data katalog dan membuka detail', (
    tester,
  ) async {
    var calls = 0;
    await openHome(
      tester,
      MockClient((_) async {
        calls++;
        return productsResponse();
      }),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Kategori Produk'));
    await tester.pumpAndSettle();
    expect(find.text('Kategori Produk'), findsOneWidget);
    expect(find.text('2 produk dalam 2 kategori'), findsOneWidget);
    expect(find.text('1 produk · Total stok 24'), findsOneWidget);
    expect(find.text('1 produk · Total stok 8'), findsOneWidget);
    await tester.tap(find.text('1 produk · Total stok 24'));
    await tester.pumpAndSettle();
    expect(find.text('Kopi Nusantara'), findsOneWidget);
    expect(find.text('Lampu Meja'), findsNothing);
    await tester.tap(find.text('Kopi Nusantara'));
    await tester.pumpAndSettle();
    expect(find.text('Detail produk'), findsOneWidget);
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Kategori Produk'), findsOneWidget);
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('KatalogKu'), findsOneWidget);
    expect(calls, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Kategori kosong menampilkan petunjuk', (tester) async {
    final collection = ProductCollectionController();
    addTearDown(collection.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: CategoryScreen(products: const [], collection: collection),
      ),
    );
    expect(find.text('Belum ada kategori'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
