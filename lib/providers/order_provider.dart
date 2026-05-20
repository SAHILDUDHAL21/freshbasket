import 'package:flutter/material.dart';
import '../data/models/cart_item.dart';
import '../data/models/order_model.dart';

class OrderProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => [..._orders];

  void addOrder(List<CartItem> cartProducts, double total) {
    _orders.insert(
      0,
      OrderModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        amount: total,
        dateTime: DateTime.now(),
        products: cartProducts,
        status: 'Delivered', // For demonstration
      ),
    );
    notifyListeners();
  }
}
