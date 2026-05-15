/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _service;
  final List<OrderModel> orders = [];
  OrderProvider(this._service);
  Future<OrderModel> place(String userId, List<CartItemModel> items, double total, AddressModel address) async { final id = const Uuid().v4(); final order = OrderModel(orderId: id, userId: userId, items: items, totalAmount: total, shippingAddress: address, createdAt: DateTime.now(), updatedAt: DateTime.now()); orders.insert(0, order); notifyListeners(); await _service.placeOrder(order); return order; }
}
