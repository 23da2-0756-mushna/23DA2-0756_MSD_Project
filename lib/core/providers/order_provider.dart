import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';
import '../models/order_model.dart';
import '../providers/session_provider.dart';
import '../services/api_service.dart';

class OrderProvider extends ChangeNotifier {
  OrderProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;
  SessionProvider? _sessionProvider;
  final List<Order> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void attachSession(SessionProvider sessionProvider) {
    final previousEmail = _sessionProvider?.user?.email;
    final nextEmail = sessionProvider.user?.email;
    _sessionProvider = sessionProvider;

    if (nextEmail == null) {
      if (_orders.isNotEmpty) {
        _orders.clear();
        notifyListeners();
      }
      return;
    }

    if (previousEmail != nextEmail) {
      loadOrders();
    }
  }

  Future<void> loadOrders() async {
    final email = _sessionProvider?.user?.email;
    if (email == null) {
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final payload = await _apiService.getOrders(email);
      _orders
        ..clear()
        ..addAll(
          payload.map(
            (item) => Order.fromJson(Map<String, dynamic>.from(item as Map)),
          ),
        );
    } catch (error) {
      _error = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Order> placeOrder({
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    required String shippingAddress,
    required String paymentMethod,
    required String? promoCode,
    required List<CartItem> cartItems,
  }) async {
    final payload = {
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
      'promoCode': promoCode,
      'items': cartItems
          .map(
            (item) => {
              'productId': item.product.id,
              'quantity': item.quantity,
            },
          )
          .toList(),
    };

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final orderJson = await _apiService.createOrder(payload);
      final order = Order.fromJson(orderJson);
      _orders.insert(0, order);
      return order;
    } catch (error) {
      _error = error.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus newStatus) async {
    final orderIndex = _orders.indexWhere((order) => order.orderId == orderId);
    if (orderIndex == -1) {
      return;
    }

    final previousOrder = _orders[orderIndex];
    _orders[orderIndex] = _copyOrderWithStatus(previousOrder, newStatus);
    _error = null;
    notifyListeners();

    try {
      final updatedOrderJson = await _apiService.updateOrderStatus(
        orderId: orderId,
        status: _statusToApiValue(newStatus),
      );
      _orders[orderIndex] = Order.fromJson(updatedOrderJson);
    } catch (error) {
      _orders[orderIndex] = previousOrder;
      _error = error.toString();
      notifyListeners();
      rethrow;
    }

    notifyListeners();
  }

  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.orderId == orderId);
    } catch (_) {
      return null;
    }
  }

  Order _copyOrderWithStatus(Order order, OrderStatus status) {
    return Order(
      orderId: order.orderId,
      orderDate: order.orderDate,
      items: order.items,
      subtotal: order.subtotal,
      discount: order.discount,
      tax: order.tax,
      shippingCost: order.shippingCost,
      total: order.total,
      status: status,
      shippingAddress: order.shippingAddress,
      customerName: order.customerName,
      customerEmail: order.customerEmail,
      customerPhone: order.customerPhone,
      paymentMethod: order.paymentMethod,
      promoCode: order.promoCode,
      estimatedDelivery: order.estimatedDelivery,
    );
  }

  String _statusToApiValue(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'pending';
      case OrderStatus.confirmed:
        return 'confirmed';
      case OrderStatus.processing:
        return 'processing';
      case OrderStatus.shipped:
        return 'shipped';
      case OrderStatus.inTransit:
        return 'inTransit';
      case OrderStatus.delivered:
        return 'delivered';
    }
  }
}
