# Mini Katalog Uygulaması

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. "Mobil Uygulama Geliştirme (Android / iOS)" eğitiminin bitirme projesidir. Ürünler listelenir, aranır, detayları incelenir ve simülasyon amaçlı bir sepete eklenir.

## Özellikler

- Banner, kategoriler ve öne çıkan ürünlerin olduğu ana sayfa
- `GridView` ile kart tabanlı ürün listesi
- Ürün adına göre arama, kategoriye göre filtreleme
- Her ürünün fotoğrafından alınan renkle boyanan kart, detay sayfası ve sepet satırı
- Görsel, açıklama ve özellikleri gösteren ürün detayı
- Karttan veya detaydan sepete ekleme, sepetten çıkarma, toplam tutar ve Checkout simülasyonu
- Adlandırılmış rotalar (Named Routes) ve Route Arguments ile veri taşıma
- `setState` ile durum güncelleme
- Ürünleri `assets` içindeki JSON dosyasından okuma (internet gerekmez)

## Kullanılan sürümler

- Flutter 3.50.3 (stable)
- Dart 3.14.3

Arayüzde yalnızca `material.dart` kullanılmıştır, ekstra paket yoktur.

## Çalıştırma adımları

1. [Flutter SDK](https://docs.flutter.dev/get-started/install) ve Android Studio kurulu olmalıdır. `flutter doctor` ile kontrol edebilirsiniz.
2. Projeyi bilgisayarınıza indirip klasörüne girin.
3. Bağımlılıkları yükleyin:

   ```
   flutter pub get
   ```

4. Bir Android emülatörü açın veya telefonunuzu bağlayın, ardından:

   ```
   flutter run
   ```

Testleri çalıştırmak için: `flutter test`

> Windows'ta proje yolunda Türkçe karakter (ör. `Masaüstü`) bulunması Android derlemesinde hataya yol açabilir.

## Klasör yapısı

```
lib/
  main.dart      Uygulama girişi ve rotalar
  models/        Product ve Cart sınıfları, kategoriler
  services/      JSON okuma
  screens/       Ana sayfa, ürün listesi, ürün detayı, sepet
  widgets/       Tekrar kullanılan arayüz parçaları
  theme/         Renkler
assets/
  data/          products.json
  images/        Banner ve ürün görselleri
test/            Model ve ekran testleri
screenshots/     Ekran görüntüleri
```

## Ekran görüntüleri

| Ana sayfa | Ürün listesi | Kategori | Arama |
|---|---|---|---|
| <img src="screenshots/01-ana-sayfa.png" width="200"> | <img src="screenshots/02-urun-listesi.png" width="200"> | <img src="screenshots/03-kategori.png" width="200"> | <img src="screenshots/04-arama.png" width="200"> |

| Ürün detayı | Açıklama | Sepet | Boş sepet |
|---|---|---|---|
| <img src="screenshots/05-urun-detayi.png" width="200"> | <img src="screenshots/06-aciklama.png" width="200"> | <img src="screenshots/07-sepet.png" width="200"> | <img src="screenshots/08-bos-sepet.png" width="200"> |
