enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  inTransit,
  delivered,
}

OrderStatus orderStatusFromString(String? value) {
  switch (value) {
    case 'confirmed':
      return OrderStatus.confirmed;
    case 'processing':
      return OrderStatus.processing;
    case 'shipped':
      return OrderStatus.shipped;
    case 'inTransit':
      return OrderStatus.inTransit;
    case 'delivered':
      return OrderStatus.delivered;
    case 'pending':
    default:
      return OrderStatus.pending;
  }
}

class Order {
  final String orderId;
  final DateTime orderDate;
  final List<OrderItem> items;
  final double subtotal;
  final double discount;
  final double tax;
  final double shippingCost;
  final double total;
  final OrderStatus status;
  final String shippingAddress;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String paymentMethod;
  final String? promoCode;
  final DateTime? estimatedDelivery;

  Order({
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.subtotal,
    required this.discount,
    required this.tax,
    required this.shippingCost,
    required this.total,
    required this.status,
    required this.shippingAddress,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.paymentMethod,
    this.promoCode,
    this.estimatedDelivery,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId']?.toString() ?? '',
      orderDate: DateTime.parse(json['orderDate'].toString()),
      items: (json['items'] as List<dynamic>)
          .map((item) => OrderItem.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      discount: ((json['discount'] ?? 0) as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      shippingCost: (json['shippingCost'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      status: orderStatusFromString(json['status']?.toString()),
      shippingAddress: json['shippingAddress']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      customerEmail: json['customerEmail']?.toString() ?? '',
      customerPhone: json['customerPhone']?.toString() ?? '',
      paymentMethod: json['paymentMethod']?.toString() ?? '',
      promoCode: json['promoCode']?.toString(),
      estimatedDelivery: json['estimatedDelivery'] == null
          ? null
          : DateTime.tryParse(json['estimatedDelivery'].toString()),
    );
  }

  String getStatusText() {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.inTransit:
        return 'In Transit';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  double getStatusProgress() {
    switch (status) {
      case OrderStatus.pending:
        return 0.1;
      case OrderStatus.confirmed:
        return 0.25;
      case OrderStatus.processing:
        return 0.4;
      case OrderStatus.shipped:
        return 0.6;
      case OrderStatus.inTransit:
        return 0.8;
      case OrderStatus.delivered:
        return 1.0;
    }
  }
}

class OrderItem {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId']?.toString() ?? '',
      productName: json['productName']?.toString() ?? '',
      productImage: json['productImage']?.toString() ?? '',
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
    };
  }

  double get total => price * quantity;
}
