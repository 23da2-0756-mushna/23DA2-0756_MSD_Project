import 'package:fashion_store_app/core/models/product_model.dart';

class CartItem {
  final Product product;
  final int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  double get total => product.price * quantity;

  CartItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final nestedProduct = json['product'];
    if (nestedProduct is Map<String, dynamic>) {
      return CartItem(
        product: Product.fromJson(nestedProduct),
        quantity: (json['quantity'] as num).toInt(),
      );
    }

    return CartItem(
      product: Product(
        id: (json['productId'] as num).toInt(),
        name: json['productName']?.toString() ?? '',
        price: (json['price'] as num).toDouble(),
        imageUrl: json['productImage']?.toString() ?? '',
        category: json['category']?.toString() ?? '',
        rating: ((json['rating'] ?? 0) as num).toDouble(),
        reviews: ((json['reviews'] ?? 0) as num).toInt(),
        description: json['description']?.toString() ?? '',
        featured: json['featured'] == true,
        stock: ((json['stock'] ?? 0) as num).toInt(),
      ),
      quantity: (json['quantity'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': product.id,
      'productName': product.name,
      'productImage': product.imageUrl,
      'price': product.price,
      'quantity': quantity,
      'category': product.category,
      'rating': product.rating,
      'reviews': product.reviews,
      'description': product.description,
      'featured': product.featured,
      'stock': product.stock,
      'product': product.toJson(),
    };
  }
}
