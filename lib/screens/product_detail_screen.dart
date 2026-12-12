import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import '../widgets/cart_icon_button.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Future<void> openCart() async {
    await Navigator.pushNamed(context, '/cart');
    // Sepetten direkt ana sayfaya dönülmüş olabilir
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Ana sayfadan gönderilen ürünü burada alıyoruz
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    Color productColor = Color(int.parse(product.color));

    return Scaffold(
      backgroundColor: productColor,
      appBar: AppBar(
        backgroundColor: productColor,
        foregroundColor: darkBlue,
        scrolledUnderElevation: 0,
        actions: [CartIconButton(onPressed: openCart)],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              product.image,
              width: double.infinity,
              height: 320,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: darkBlue,
                    ),
                  ),
                  Text(
                    product.tagline,
                    style: const TextStyle(fontSize: 18, color: darkBlue),
                  ),
                  const SizedBox(height: 24),
                  buildTitle('Specifications'),
                  buildSpecs(product),
                  const SizedBox(height: 24),
                  buildTitle('Description'),
                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: darkBlue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: buildBottomBar(product),
    );
  }

  Widget buildTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: darkBlue,
        ),
      ),
    );
  }

  Widget buildSpecs(Product product) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      child: Column(
        children: [
          // specs bir Map, her özellik için bir satır oluşturuyoruz
          for (var spec in product.specs.entries)
            ListTile(
              title: Text(spec.key),
              trailing: Text(
                spec.value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: darkBlue,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Altta sabit duran fiyat ve sepet butonu
  Widget buildBottomBar(Product product) {
    bool inCart = cart.contains(product);

    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  product.price,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: darkBlue,
                  ),
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(140, 54)),
                onPressed: () {
                  // Ürün zaten sepetteyse buton sepeti açar
                  if (inCart) {
                    openCart();
                  } else {
                    setState(() {
                      cart.add(product);
                    });
                  }
                },
                child: Text(inCart ? 'View cart' : 'Add to cart'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
