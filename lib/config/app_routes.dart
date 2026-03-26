import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/orders_screen.dart';
import '../screens/wishlist_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/notifications_screen.dart';
import '../models/product_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String dashboard = '/dashboard';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orders = '/orders';
  static const String wishlist = '/wishlist';
  static const String profile = '/profile';
  static const String notifications = '/notifications';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildPageRoute(const SplashScreen(), settings);
      case dashboard:
        return _buildPageRoute(const DashboardScreen(), settings);
      case productDetail:
        final product = settings.arguments as Product;
        return _buildPageRoute(ProductDetailScreen(product: product), settings);
      case cart:
        return _buildPageRoute(const CartScreen(), settings);
      case checkout:
        return _buildPageRoute(const CheckoutScreen(), settings);
      case orders:
        return _buildPageRoute(const OrdersScreen(), settings);
      case wishlist:
        return _buildPageRoute(const WishlistScreen(), settings);
      case profile:
        return _buildPageRoute(const ProfileScreen(), settings);
      case notifications:
        return _buildPageRoute(const NotificationsScreen(), settings);
      default:
        return _buildPageRoute(const DashboardScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}