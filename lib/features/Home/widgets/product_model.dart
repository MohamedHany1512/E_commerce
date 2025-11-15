class Product {
    final int id;
  final String name;
  final String description;
  final String image;
final  double rating;
final  double price;
  final String category;
final int count;
  Product(  {
   required this.id,
    required this.rating,required this.price, 
    required this.name,
    required this.description,
    required this.image,
  required this.count,
      required this.category,
  });
    factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: (json['rating']['rate'] as num).toDouble(),
      count: json['rating']['count'],
    );
  }
}
