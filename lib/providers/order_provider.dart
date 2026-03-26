import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../data/static_data.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];

  OrderProvider() {
    _orders = StaticData.sampleOrders;
  }

  List<Order> get orders => _orders;

  void placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required String shippingAddress,
    required String paymentMethod,
  }) {
    final newOrder = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: items,
      totalAmount: totalAmount,
      shippingAddress: shippingAddress,
      paymentMethod: paymentMethod,
      status: OrderStatus.pending,
      orderDate: DateTime.now(),
    );
    _orders.insert(0, newOrder);
    notifyListeners();
  }

  Order? getOrderById(String id) {
    try {
      return _orders.firstWhere((order) => order.id == id);
    } catch (e) {
      return null;
    }
  }
}