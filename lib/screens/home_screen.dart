import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/categories.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  // Ana sayfada gösterilecek ürünlerin id'leri
  final List<int> featuredIds = [1, 7, 18, 20];
  List<Product> featuredProducts = [];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadProducts() async {
    List<Product> products = await ProductService().loadProducts();
    setState(() {
      featuredProducts = products
          .where((product) => featuredIds.contains(product.id))
          .toList();
    });
  }

  // Ürün listesini açar, seçilen kategoriyi ve aranan kelimeyi de gönderir
  Future<void> openProducts(String category, String search) async {
    await Navigator.pushNamed(
      context,
      '/products',
      arguments: {'category': category, 'search': search},
    );
    searchController.clear();
    // Geri dönünce sepetteki sayı değişmiş olabilir, ekranı yeniliyoruz
    setState(() {});
  }

  Future<void> openDetail(Product product) async {
    await Navigator.pushNamed(context, '/detail', arguments: product);
    setState(() {});
  }

  Future<void> openCart() async {
    await Navigator.pushNamed(context, '/cart');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: mainBlue,
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 72,
        title: const Text(
          'Discover',
          style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
        ),
        actions: [CartIconButton(onPressed: openCart)],
      ),
      body: Column(
        children: [
          SearchBox(
            controller: searchController,
            onSubmitted: (text) => openProducts('All', text),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  buildBanner(),
                  buildCategories(),
                  buildFeaturedTitle(),
                  ProductGrid(
                    products: featuredProducts,
                    onTap: openDetail,
                    onCartPressed: (product) {
                      setState(() {
                        cart.addOrRemove(product);
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBanner() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.asset('assets/images/banner.png'),
      ),
    );
  }

  Widget buildCategories() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          String category = categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              label: Text(category),
              labelStyle: const TextStyle(color: darkBlue),
              backgroundColor: Colors.white,
              shape: const StadiumBorder(),
              onPressed: () => openProducts(category, ''),
            ),
          );
        },
      ),
    );
  }

  Widget buildFeaturedTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Featured',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: darkBlue,
              ),
            ),
          ),
          TextButton(
            onPressed: () => openProducts('All', ''),
            child: const Text('See all'),
          ),
        ],
      ),
    );
  }
}
