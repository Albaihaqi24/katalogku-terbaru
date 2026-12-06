import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:tugas_flutter/main.dart';
import 'package:tugas_flutter/screens/splash_screen.dart';
import 'package:tugas_flutter/services/product_service.dart';

import 'widget_test.dart' show productsResponse;

void main() {
  testWidgets('Pembuka menunggu tombol sebelum membuka katalog', (
    tester,
  ) async {
    var calls = 0;
    final service = ProductService(
      client: MockClient((_) async {
        calls++;
        return productsResponse();
      }),
    );
    addTearDown(service.dispose);
    await tester.pumpWidget(KatalogApp(service: service));
    expect(find.text('KatalogKu'), findsOneWidget);
    expect(find.text('Mulai jelajah  →'), findsOneWidget);
    expect(find.byType(KatalogHome), findsNothing);

    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(KatalogHome), findsNothing);
    expect(find.text('Mulai jelajah  →'), findsOneWidget);
    expect(calls, 0);
    await tester.tap(find.text('Mulai jelajah  →'));
    await tester.pumpAndSettle();
    expect(find.text('Mulai jelajah  →'), findsNothing);
    expect(find.text('Kopi Nusantara'), findsOneWidget);
    expect(calls, 1);

    await tester.tap(find.text('Simpanan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();
    expect(find.text('Mulai jelajah  →'), findsNothing);
    expect(calls, 1);
  });

  testWidgets('Menekan tombol berulang kali hanya membuka satu katalog', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(child: Scaffold(body: Text('Katalog tujuan'))),
      ),
    );
    await tester.tap(find.text('Mulai jelajah  →'));
    await tester.tap(find.text('Mulai jelajah  →'));
    await tester.pumpAndSettle();
    expect(find.text('Katalog tujuan'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Katalog tujuan'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Pembuka muat di ponsel kecil dengan teks besar dan tanpa animasi',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(1.8),
              disableAnimations: true,
            ),
            child: child!,
          ),
          home: const SplashScreen(
            child: Scaffold(body: Text('Katalog tujuan')),
          ),
        ),
      );
      await tester.ensureVisible(find.text('Mulai jelajah  →'));
      await tester.tap(find.text('Mulai jelajah  →'));
      await tester.pumpAndSettle();
      expect(find.text('Katalog tujuan'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
