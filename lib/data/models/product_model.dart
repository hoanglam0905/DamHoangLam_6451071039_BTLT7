class Product {
  String title;
  double price;
  String description;

  Product({
    required this.title,
    required this.price,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: json['title'],
      price: json['price'].toDouble(),
      description: json['description'],
    );
  }
}