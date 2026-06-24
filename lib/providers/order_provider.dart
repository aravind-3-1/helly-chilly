import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => [..._orders];

  List<Order> get activeOrders => _orders
      .where((o) =>
          o.status != OrderStatus.delivered &&
          o.status != OrderStatus.cancelled)
      .toList();

  List<Order> get pastOrders => _orders
      .where((o) =>
          o.status == OrderStatus.delivered ||
          o.status == OrderStatus.cancelled)
      .toList();

  String placeOrder({
    required List<CartItem> items,
    required int totalAmount,
    required String deliveryAddress,
    required String paymentMethod,
  }) {
    final orderId =
        'HC${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final order = Order(
      id: orderId,
      items: items,
      totalAmount: totalAmount,
      status: OrderStatus.placed,
      placedAt: DateTime.now(),
      deliveryAddress: deliveryAddress,
      paymentMethod: paymentMethod,
    );
    _orders.insert(0, order);
    notifyListeners();

    // Simulate status progression for demo
    _simulateOrderProgress(orderId);
    return orderId;
  }

  void _simulateOrderProgress(String orderId) async {
    await Future.delayed(const Duration(seconds: 3));
    _updateStatus(orderId, OrderStatus.preparing);

    await Future.delayed(const Duration(seconds: 5));
    _updateStatus(orderId, OrderStatus.outForDelivery);
  }

  void _updateStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        totalAmount: _orders[index].totalAmount,
        status: status,
        placedAt: _orders[index].placedAt,
        deliveryAddress: _orders[index].deliveryAddress,
        paymentMethod: _orders[index].paymentMethod,
      );
      notifyListeners();
    }
  }
}
