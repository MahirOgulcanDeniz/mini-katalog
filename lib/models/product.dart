class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String image;
  final String category;
  final String color;
  final Map<String, dynamic> specs;

  Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    required this.color,
    required this.specs,
  });

  // JSON'dan gelen veriyi Product nesnesine çevirir
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      tagline: json['tagline'],
      description: json['description'],
      price: json['price'],
      image: json['image'],
      category: json['category'],
      color: json['color'],
      specs: json['specs'],
    );
  }

  // Tam tersi: nesneyi JSON'a çevirir
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'image': image,
      'category': category,
      'color': color,
      'specs': specs,
    };
  }

  // Fiyat "$1,599" şeklinde yazı olarak geliyor.
  // Toplama yapabilmek için $ ve virgülü silip sayıya çeviriyoruz.
  int get priceNumber {
    String text = price.replaceAll('\$', '').replaceAll(',', '');
    return int.parse(text);
  }
}
