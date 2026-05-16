class ProductModel {
  final String id;
  final String name;
  final double price;
  final double discount;
  final String imageUrl;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.discount,
    required this.imageUrl,
    required this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
      discount: json['discount'].toDouble(),
      imageUrl: json['imageUrl'],
      category: json['category'],
    );
  }
}
