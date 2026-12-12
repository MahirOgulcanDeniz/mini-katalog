import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/cart.dart';
import 'package:mini_katalog/widgets/product_card.dart';

const Size phone = Size(412, 915);

// JSON okunana kadar bekler
Future<void> waitForProducts(WidgetTester tester) async {
  await tester.runAsync(() async {
    await Future.delayed(const Duration(milliseconds: 300));
  });
  await tester.pumpAndSettle();
}

// Uygulamayı verilen ekran boyutunda açar
Future<void> openApp(WidgetTester tester, Size size) async {
  cart.clear();
  // Önceki testten kalan JSON önbelleğini temizler
  rootBundle.clear();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const MyApp());
  await waitForProducts(tester);
}

// Bir yere dokunur ve yeni sayfanın açılmasını bekler
Future<void> tapAndWait(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await waitForProducts(tester);
}

void main() {
  testWidgets('ana sayfada 4 ürün var, See all listeyi açıyor', (tester) async {
    await openApp(tester, phone);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.byType(ProductCard), findsNWidgets(4));

    await tapAndWait(tester, find.text('See all'));
    expect(find.text('All products'), findsOneWidget);
    expect(find.byType(ProductCard), findsNWidgets(20));
  });

  testWidgets('kategori ve arama listeye taşınıyor', (tester) async {
    await openApp(tester, phone);
    await tapAndWait(tester, find.text('Mac'));
    expect(find.byType(ProductCard), findsNWidgets(5));

    // Listedeyken de filtre değiştirilebilmeli
    await tapAndWait(tester, find.widgetWithText(ChoiceChip, 'iPad'));
    expect(find.byType(ProductCard), findsNWidgets(3));
    await tapAndWait(tester, find.byType(BackButton));

    await tester.enterText(find.byType(TextField), 'homepod');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump(const Duration(seconds: 1));
    await waitForProducts(tester);
    expect(find.text('All products'), findsOneWidget);
    expect(find.byType(ProductCard), findsNWidgets(2));

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No products found'), findsOneWidget);
  });

  testWidgets('ana sayfada eklenen ürün listede de ekli görünüyor', (
    tester,
  ) async {
    await openApp(tester, phone);
    await tapAndWait(tester, find.byIcon(Icons.add).first);
    expect(cart.items.length, 1);

    await tapAndWait(tester, find.text('See all'));
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tapAndWait(tester, find.byIcon(Icons.check));
    expect(cart.items.length, 0);
  });

  testWidgets('listeden detaya, sepete ve checkout', (tester) async {
    await openApp(tester, phone);
    await tapAndWait(tester, find.text('See all'));
    await tapAndWait(tester, find.text('iPhone 15 Pro'));
    expect(find.text('A17 Pro'), findsOneWidget);

    await tapAndWait(tester, find.text('Add to cart'));
    await tapAndWait(tester, find.text('View cart'));
    expect(find.text('Items: 1'), findsOneWidget);

    await tapAndWait(tester, find.byIcon(Icons.delete_outline));
    expect(find.text('Your cart is empty'), findsOneWidget);

    await tapAndWait(tester, find.byType(BackButton));
    await tapAndWait(tester, find.text('Add to cart'));
    await tapAndWait(tester, find.text('View cart'));
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Order placed (demo)'), findsOneWidget);
    expect(cart.items.length, 0);

    // Üç sayfa açıkken ana sayfaya dönüş
    await tapAndWait(tester, find.text('Browse products'));
    expect(find.text('Discover'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('küçük ve yatay ekranda taşma yok', (tester) async {
    for (Size size in [const Size(320, 568), const Size(915, 412)]) {
      await openApp(tester, size);
      await tapAndWait(tester, find.text('See all'));
      await tapAndWait(tester, find.byTooltip('Cart'));
      expect(tester.takeException(), isNull);
      await tapAndWait(tester, find.text('Browse products'));
    }
  });
}
