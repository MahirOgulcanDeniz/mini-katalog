import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onCartPressed;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onCartPressed,
  });

  @override
  Widget build(BuildContext context) {
    bool inCart = cart.contains(product);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      // Kartın rengi JSON'dan geliyor
      color: Color(int.parse(product.color)),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
            Expanded(
              // Stack sayesinde buton resmin üstünde duruyor
              child: Stack(
                children: [
                  Image.asset(
                    product.image,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: IconButton(
                        tooltip: inCart ? 'Remove from cart' : 'Add to cart',
                        onPressed: onCartPressed,
                        style: IconButton.styleFrom(
                          backgroundColor: inCart ? mainBlue : Colors.white,
                          foregroundColor: inCart ? Colors.white : mainBlue,
                        ),
                        icon: Icon(inCart ? Icons.check : Icons.add),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
