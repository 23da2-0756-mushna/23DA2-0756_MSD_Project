class Product {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviews;
  final String description;
  final bool featured;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.description,
    required this.featured,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      rating: ((json['rating'] ?? 0) as num).toDouble(),
      reviews: ((json['reviews'] ?? 0) as num).toInt(),
      description: json['description']?.toString() ?? '',
      featured: json['featured'] == true,
      stock: ((json['stock'] ?? 0) as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'reviews': reviews,
      'description': description,
      'featured': featured,
      'stock': stock,
    };
  }
}
