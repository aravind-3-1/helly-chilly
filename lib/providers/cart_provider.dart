import 'package:flutter/foundation.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  List<CartItem> get itemList => _items.values.toList();

  int get itemCount => _items.values.fold(0, (sum, item) => sum + item.quantity);

  int get subTotal =>
      _items.values.fold(0, (sum, item) => sum + item.totalPrice);

  int get deliveryFee => subTotal >= 199 ? 0 : 29;

  int get taxes => (subTotal * 0.05).round();

  int get total => subTotal + deliveryFee + taxes;

  bool isInCart(String itemId) => _items.containsKey(itemId);

  int getQuantity(String itemId) => _items[itemId]?.quantity ?? 0;

  void addItem(FoodItem item) {
    if (_items.containsKey(item.id)) {
      _items[item.id]!.quantity++;
    } else {
      _items[item.id] = CartItem(foodItem: item);
    }
    notifyListeners();
  }

  void removeItem(String itemId) {
    _items.remove(itemId);
    notifyListeners();
  }

  void decreaseQuantity(String itemId) {
    if (!_items.containsKey(itemId)) return;
    if (_items[itemId]!.quantity <= 1) {
      _items.remove(itemId);
    } else {
      _items[itemId]!.quantity--;
    }
    notifyListeners();
  }

  void increaseQuantity(String itemId) {
    if (_items.containsKey(itemId)) {
      _items[itemId]!.quantity++;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
