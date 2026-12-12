import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_card.dart';

// Ürün kartlarını iki sütun halinde gösterir
class ProductGrid extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onTap;
  final Function(Product) onCartPressed;

  const ProductGrid({
    super.key,
    required this.products,
    required this.onTap,
    required this.onCartPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // Sayfanın kendisi zaten kayıyor, o yüzden GridView'ın
      // ayrıca kaymasını kapatıyoruz
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.74,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        Product product = products[index];
        return ProductCard(
          product: product,
          onTap: () => onTap(product),
          onCartPressed: () => onCartPressed(product),
        );
      },
    );
  }
}
