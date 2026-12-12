import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../theme/app_colors.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Gerçek bir ödeme yok, sadece sepeti boşaltıp mesaj gösteriyor
  void checkout() {
    setState(() {
      cart.clear();
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Order placed (demo)')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: darkBlue,
        centerTitle: true,
        title: const Text('Cart'),
      ),
      body: cart.items.isEmpty ? buildEmptyCart() : buildCartList(),
      bottomNavigationBar: cart.items.isEmpty ? null : buildSummary(),
    );
  }

  Widget buildCartList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cart.items.length,
      itemBuilder: (context, index) {
        Product product = cart.items[index];
        return CartItemTile(
          product: product,
          onRemove: () {
            setState(() {
              cart.remove(product);
            });
          },
        );
      },
    );
  }

  Widget buildSummary() {
    return Container(
      decoration: const BoxDecoration(
        color: darkBlue,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Items: ${cart.items.length}',
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  Text(
                    '\$${cart.total}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: mainBlue,
                  minimumSize: const Size(double.infinity, 54),
                ),
                onPressed: checkout,
                child: const Text('Checkout'),
              ),
              const SizedBox(height: 8),
              const Text(
                'This is a demo. No payment is taken.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_basket_outlined, size: 80, color: mainBlue),
          const SizedBox(height: 16),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: darkBlue,
            ),
          ),
          const SizedBox(height: 4),
          const Text('Add items to start shopping'),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              // Ana sayfaya kadar olan sayfaları kapatır
              Navigator.popUntil(context, ModalRoute.withName('/'));
            },
            child: const Text('Browse products'),
          ),
        ],
      ),
    );
  }
}
