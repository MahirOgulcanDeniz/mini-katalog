import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/cart.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/services/product_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('JSON dosyasından 20 ürün okunuyor', () async {
    List<Product> products = await ProductService().loadProducts();
    expect(products.length, 20);
    expect(products.first.name, 'iPhone 15 Pro');
  });

  test('toJson ve fromJson aynı ürünü veriyor', () async {
    List<Product> products = await ProductService().loadProducts();
    for (Product product in products) {
      Product copy = Product.fromJson(product.toJson());
      expect(copy.toJson(), product.toJson());
    }
  });

  test('sepete ekleme, çıkarma ve toplam', () async {
    List<Product> products = await ProductService().loadProducts();
    Product iphone = products[0]; // $999
    Product macbook = products[5]; // $2,499
    Cart testCart = Cart();

    testCart.add(iphone);
    testCart.add(iphone); // ikinci kez eklenmemeli

    // JSON'dan tekrar okunan aynı ürün de eklenmemeli
    List<Product> sameProducts = await ProductService().loadProducts();
    testCart.add(sameProducts[0]);

    testCart.add(macbook);
    expect(testCart.items.length, 2);
    expect(testCart.total, 3498);

    testCart.remove(iphone);
    expect(testCart.total, 2499);
  });
}
