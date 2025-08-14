class Product {
  final String id;
  final String name;
  final int price;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']['value'] as String,
      name: json['name']['value'] as String,
      price: (json['price']['value'] as num).toInt(),
      image: json['image']['value'] as String,
    );
  }
}
