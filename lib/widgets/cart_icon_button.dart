import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../theme/app_colors.dart';

// Sepet ikonu, üstünde sepetteki ürün sayısı yazıyor
class CartIconButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CartIconButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Badge(
        isLabelVisible: cart.items.isNotEmpty,
        label: Text('${cart.items.length}'),
        backgroundColor: darkBlue,
        child: IconButton(
          tooltip: 'Cart',
          onPressed: onPressed,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: mainBlue,
          ),
          icon: const Icon(Icons.shopping_basket_outlined),
        ),
      ),
    );
  }
}
