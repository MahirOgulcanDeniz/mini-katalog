import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/categories.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../theme/app_colors.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_box.dart';

// Bütün ürünlerin olduğu sayfa, arama ve kategori filtresi burada
class ProductListScreen extends StatefulWidget {
  final String category;
  final String search;

  const ProductListScreen({
    super.key,
    required this.category,
    required this.search,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController searchController = TextEditingController();

  List<Product> products = [];
  bool isLoading = true;
  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    // Ana sayfada seçilen kategori ve aranan kelimeyle başlıyoruz
    selectedCategory = widget.category;
    searchController.text = widget.search;
    loadProducts();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadProducts() async {
    List<Product> result = await ProductService().loadProducts();
    // Ürünler gelmeden sayfadan çıkıldıysa setState hata verir
    if (!mounted) return;
    setState(() {
      products = result;
      isLoading = false;
    });
  }

  // Seçili kategoriye ve aranan kelimeye uyan ürünleri bulur
  List<Product> getFilteredProducts() {
    String search = searchController.text.trim().toLowerCase();

    return products.where((product) {
      bool categoryOk =
          selectedCategory == 'All' || product.category == selectedCategory;
      bool searchOk = product.name.toLowerCase().contains(search);
      return categoryOk && searchOk;
    }).toList();
  }

  Future<void> openDetail(Product product) async {
    await Navigator.pushNamed(context, '/detail', arguments: product);
    if (mounted) setState(() {});
  }

  Future<void> openCart() async {
    await Navigator.pushNamed(context, '/cart');
    // Sepetten direkt ana sayfaya dönülmüş olabilir
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: mainBlue,
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text(
          selectedCategory == 'All' ? 'All products' : selectedCategory,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [CartIconButton(onPressed: openCart)],
      ),
      body: Column(
        children: [
          SearchBox(
            controller: searchController,
            onChanged: (text) {
              setState(() {});
            },
          ),
          const SizedBox(height: 12),
          buildCategories(),
          Expanded(child: SingleChildScrollView(child: buildProducts())),
        ],
      ),
    );
  }

  Widget buildCategories() {
    List<String> options = ['All', ...categories];

    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: options.length,
        itemBuilder: (context, index) {
          String category = options[index];
          bool isSelected = category == selectedCategory;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              showCheckmark: false,
              shape: const StadiumBorder(),
              backgroundColor: Colors.white,
              selectedColor: darkBlue,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : darkBlue,
              ),
              onSelected: (value) {
                setState(() {
                  selectedCategory = category;
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget buildProducts() {
    if (isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }

    List<Product> filtered = getFilteredProducts();

    if (filtered.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text('No products found', style: TextStyle(fontSize: 16)),
        ),
      );
    }

    return ProductGrid(
      products: filtered,
      onTap: openDetail,
      onCartPressed: (product) {
        setState(() {
          cart.addOrRemove(product);
        });
      },
    );
  }
}
