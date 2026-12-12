import 'product.dart';

class Cart {
  List<Product> items = [];

  // Aynı ürün mü diye id'ye bakıyoruz, çünkü ana sayfa ve ürün listesi
  // ürünleri JSON'dan ayrı ayrı okuyor
  bool contains(Product product) {
    return items.any((item) => item.id == product.id);
  }

  void add(Product product) {
    // Aynı ürün sepete iki kere eklenmesin
    if (!contains(product)) {
      items.add(product);
    }
  }

  void remove(Product product) {
    items.removeWhere((item) => item.id == product.id);
  }

  // Kartlardaki buton için: sepette yoksa ekler, varsa çıkarır
  void addOrRemove(Product product) {
    if (contains(product)) {
      remove(product);
    } else {
      add(product);
    }
  }

  void clear() {
    items.clear();
  }

  int get total {
    int sum = 0;
    for (Product product in items) {
      sum += product.priceNumber;
    }
    return sum;
  }
}

// Bütün sayfalar aynı sepeti kullansın diye burada oluşturuyoruz.
// Uygulama kapanınca sepet sıfırlanır.
final Cart cart = Cart();
