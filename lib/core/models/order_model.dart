enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  inTransit,
  delivered,
}

class Order {
  final String orderId;
  final DateTime orderDate;
  final List<OrderItem> items;
  final double subtotal;
  final double tax;
  final double shippingCost;
  final double total;
  final OrderStatus status;
  final String shippingAddress;
  final String customerName;
  final String customerEmail;
  final String paymentMethod;
  final DateTime? estimatedDelivery;

  Order({
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.shippingCost,
    required this.total,
    required this.status,
    required this.shippingAddress,
    required this.customerName,
    required this.customerEmail,
    required this.paymentMethod,
    this.estimatedDelivery,
  });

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

  double get total => price * quantity;
}
