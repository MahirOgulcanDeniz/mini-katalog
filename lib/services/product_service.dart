import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductService {
  // Ürünleri assets içindeki JSON dosyasından okur
  Future<List<Product>> loadProducts() async {
    String text = await rootBundle.loadString('assets/data/products.json');
    Map<String, dynamic> json = jsonDecode(text);

    List<Product> products = [];
    for (var item in json['data']) {
      products.add(Product.fromJson(item));
    }
    return products;
  }
}
