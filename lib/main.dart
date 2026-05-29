import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fashion_store_app/core/providers/cart_provider.dart';
import 'package:fashion_store_app/core/providers/order_provider.dart';
import 'package:fashion_store_app/core/providers/product_provider.dart';
import 'package:fashion_store_app/core/providers/session_provider.dart';
import 'package:fashion_store_app/core/theme/app_theme.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProxyProvider<SessionProvider, CartProvider>(
          create: (_) => CartProvider(),
          update: (_, sessionProvider, cartProvider) {
            final provider = cartProvider ?? CartProvider();
            provider.attachSession(sessionProvider);
            return provider;
          },
        ),
        ChangeNotifierProxyProvider<SessionProvider, OrderProvider>(
          create: (_) => OrderProvider(),
          update: (_, sessionProvider, orderProvider) {
            final provider = orderProvider ?? OrderProvider();
            provider.attachSession(sessionProvider);
            return provider;
          },
        ),
      ],
      child: MaterialApp(
        title: 'Fashion Store',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routes: AppRoutes.routes,
        initialRoute: '/',
      ),
    );
  }
}
