import 'package:flutter/material.dart';
import 'package:fashion_store_app/core/models/cart_item_model.dart';
import 'package:fashion_store_app/core/models/product_model.dart';
import 'package:fashion_store_app/core/providers/session_provider.dart';
import 'package:fashion_store_app/core/services/api_service.dart';

class CartProvider extends ChangeNotifier {
  CartProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;
  final List<CartItem> _items = [];
  SessionProvider? _sessionProvider;
  bool _isLoading = false;
  String? _error;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get itemCount => _items.length;

  int get totalQuantity {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.total);
  }

  void attachSession(SessionProvider sessionProvider) {
    final previousUserId = _sessionProvider?.user?.id;
    final nextUserId = sessionProvider.user?.id;
    _sessionProvider = sessionProvider;

    if (nextUserId == null) {
      if (_items.isNotEmpty) {
        _items.clear();
        notifyListeners();
      }
      return;
    }

    if (previousUserId != nextUserId) {
      loadCart();
    }
  }

  Future<void> loadCart() async {
    final userId = _sessionProvider?.user?.id;
    if (userId == null) {
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final payload = await _apiService.getCart(userId);
      _items
        ..clear()
        ..addAll(
          payload.map(
            (item) => CartItem.fromJson(Map<String, dynamic>.from(item as Map)),
          ),
        );
    } catch (error) {
      _error = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    await _runCartMutation(() {
      final existingIndex =
          _items.indexWhere((item) => item.product.id == product.id);

      if (existingIndex >= 0) {
        final updatedItem = _items[existingIndex].copyWith(
          quantity: _items[existingIndex].quantity + quantity,
        );
        _items[existingIndex] = updatedItem;
      } else {
        _items.add(CartItem(product: product, quantity: quantity));
      }
    });
  }

  Future<void> removeFromCart(int productId) async {
    await _runCartMutation(() {
      _items.removeWhere((item) => item.product.id == productId);
    });
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    await _runCartMutation(() {
      final index = _items.indexWhere((item) => item.product.id == productId);
      if (index < 0) {
        return;
      }

      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
    });
  }

  Future<void> clearCart() async {
    await _runCartMutation(() {
      _items.clear();
    });
  }

  Future<void> _runCartMutation(VoidCallback mutation) async {
    final previousItems = _copyItems(_items);
    _error = null;
    mutation();
    notifyListeners();

    try {
      await _persistCart();
      _error = null;
    } catch (error) {
      _items
        ..clear()
        ..addAll(previousItems);
      _error = error.toString();
      notifyListeners();
      rethrow;
    }
  }

  List<CartItem> _copyItems(List<CartItem> source) {
    return source.map((item) => item.copyWith()).toList();
  }

  Future<void> _persistCart() async {
    final userId = _sessionProvider?.user?.id;
    if (userId == null) {
      return;
    }

    if (_items.isEmpty) {
      await _apiService.clearCart(userId);
      return;
    }

    await _apiService.saveCart(
      userId,
      _items.map((item) => item.toJson()).toList(),
    );
  }
}
