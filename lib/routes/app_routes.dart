import 'package:flutter/material.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/product/product_list_screen.dart';
import '../features/product/product_detail_screen.dart';
import '../features/cart/cart_screen.dart';
import '../features/checkout/checkout_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/orders/track_orders_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => LoginScreen(),
    '/home': (context) => HomeScreen(),
    '/products': (context) => ProductListScreen(),
    '/productDetails': (context) => ProductDetailScreen(),
    '/cart': (context) => CartScreen(),
    '/checkout': (context) => CheckoutScreen(),
    '/profile': (context) => ProfileScreen(),
    '/trackOrders': (context) => TrackOrdersScreen(),
  };
}