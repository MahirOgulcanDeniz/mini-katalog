import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';

// Sepetteki bir ürün satırı
class CartItemTile extends StatelessWidget {
  final Product product;
  final VoidCallback onRemove;

  const CartItemTile({
    super.key,
    required this.product,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Color(int.parse(product.color)),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Image.asset(
            product.image,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkBlue,
                  ),
                ),
                Text(
                  product.price,
                  style: const TextStyle(fontSize: 15, color: darkBlue),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove',
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline, color: darkBlue),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
