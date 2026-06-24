import 'cart_item.dart';

enum OrderStatus { placed, preparing, outForDelivery, delivered, cancelled }

class Order {
  final String id;
  final List<CartItem> items;
  final int totalAmount;
  final OrderStatus status;
  final DateTime placedAt;
  final String deliveryAddress;
  final String paymentMethod;

  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.placedAt,
    required this.deliveryAddress,
    required this.paymentMethod,
  });

  String get statusLabel {
    switch (status) {
      case OrderStatus.placed:
        return 'Order Placed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get statusEmoji {
    switch (status) {
      case OrderStatus.placed:
        return '🛒';
      case OrderStatus.preparing:
        return '👨‍🍳';
      case OrderStatus.outForDelivery:
        return '🛵';
      case OrderStatus.delivered:
        return '✅';
      case OrderStatus.cancelled:
        return '❌';
    }
  }
}
