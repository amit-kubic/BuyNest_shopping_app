class Product {
  final int id;
  final String title;
  final double price;
  final String description;   // 👈 ADD
  final String image;
  final String category;
  final double rating;        // 👈 ADD
  final int ratingCount;      // 👈 ADD
  int quantity;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
    required this.ratingCount,
    this.quantity = 1,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],   // 👈 MAP
      image: json['image'],
      category: json['category'],
      rating: (json['rating']['rate'] as num).toDouble(),  // 👈 MAP
      ratingCount: json['rating']['count'],                // 👈 MAP
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'image': image,
      'category': category,
      'rating': {
        'rate': rating,
        'count': ratingCount,
      },
    };
  }
}