class Product {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviews;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviews,
  });

  // Sample products data with network images
  static List<Product> sampleProducts = [
    Product(
      id: 1,
      name: "Casual T-Shirt",
      price: 29.99,
      imageUrl: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&h=500&fit=crop",
      category: "Men",
      rating: 4.5,
      reviews: 128,
    ),
    Product(
      id: 2,
      name: "Denim Jacket",
      price: 79.99,
      imageUrl: "https://images.unsplash.com/photo-1495521821757-a1efb6729352?w=500&h=500&fit=crop",
      category: "Men",
      rating: 4.8,
      reviews: 95,
    ),
    Product(
      id: 3,
      name: "Summer Dress",
      price: 49.99,
      imageUrl: "https://images.unsplash.com/photo-1572804419368-7f92d90f7e78?w=500&h=500&fit=crop",
      category: "Women",
      rating: 4.6,
      reviews: 152,
    ),
    Product(
      id: 4,
      name: "Casual Sneakers",
      price: 89.99,
      imageUrl: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&h=500&fit=crop",
      category: "Shoes",
      rating: 4.7,
      reviews: 210,
    ),
    Product(
      id: 5,
      name: "Leather Belt",
      price: 39.99,
      imageUrl: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop",
      category: "Accessories",
      rating: 4.4,
      reviews: 87,
    ),
    Product(
      id: 6,
      name: "Winter Sweater",
      price: 59.99,
      imageUrl: "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=500&h=500&fit=crop",
      category: "Women",
      rating: 4.9,
      reviews: 176,
    ),
  ];
}
