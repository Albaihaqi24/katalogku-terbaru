import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'controllers/product_collection_controller.dart';
import 'screens/collection_screen.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'services/product_service.dart';

void main() => runApp(const KatalogApp());

class KatalogApp extends StatelessWidget {
  const KatalogApp({super.key, this.service});

  final ProductService? service;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF176B58));
    return MaterialApp(
      title: 'KatalogKu',
      debugShowCheckedModeBanner: false,
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF6F8F7),
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: scheme.outlineVariant),
          ),
        ),
      ),
      home: SplashScreen(child: KatalogHome(service: service)),
    );
  }
}

class KatalogHome extends StatefulWidget {
  const KatalogHome({super.key, this.service});

  final ProductService? service;

  @override
  State<KatalogHome> createState() => _KatalogHomeState();
}

class _KatalogHomeState extends State<KatalogHome> {
  int _selectedIndex = 0;
  late final ProductCollectionController _collection;

  @override
  void initState() {
    super.initState();
    _collection = ProductCollectionController();
  }

  @override
  void dispose() {
    _collection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _collection,
      builder: (context, _) => Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            HomeScreen(service: widget.service, collection: _collection),
            CollectionScreen(
              collection: _collection,
              onBrowse: () => setState(() => _selectedIndex = 0),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront),
              label: 'Katalog',
            ),
            NavigationDestination(
              icon: _collection.cartCount == 0
                  ? const Icon(Icons.shopping_bag_outlined)
                  : Badge(
                      label: Text('${_collection.cartCount}'),
                      child: const Icon(Icons.shopping_bag_outlined),
                    ),
              selectedIcon: _collection.cartCount == 0
                  ? const Icon(Icons.shopping_bag)
                  : Badge(
                      label: Text('${_collection.cartCount}'),
                      child: const Icon(Icons.shopping_bag),
                    ),
              label: 'Simpanan',
            ),
          ],
        ),
      ),
    );
  }
}
