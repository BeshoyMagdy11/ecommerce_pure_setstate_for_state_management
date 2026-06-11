import '../models/order.dart';

class OrderController {
  final List<Order> _orders = [];

  List<Order> get orders => _orders; // Getter to access the orders

  void addOrder(Order order) {
    _orders.add(order);
  }

  void removeOrder(Order order) {
    _orders.remove(order);
  }

  int get totalOrders => _orders.length;
}
