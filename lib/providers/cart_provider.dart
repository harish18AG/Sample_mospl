/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _service;
  final List<CartItemModel> items = [];
  CartProvider(this._service);
  double get total => items.fold(0, (sum, item) => sum + item.price * item.quantity);
  void add(ProductModel p) { final i = items.indexWhere((e) => e.productId == p.productId); if (i >= 0) { final e = items[i]; items[i] = CartItemModel(productId: e.productId, name: e.name, price: e.price, imageUrl: e.imageUrl, quantity: e.quantity + 1); } else { items.add(CartItemModel(productId: p.productId, name: p.name, price: p.price, imageUrl: p.imageUrls.isEmpty ? '' : p.imageUrls.first)); } notifyListeners(); }
  void remove(String id) { items.removeWhere((e) => e.productId == id); notifyListeners(); }
  Future<void> sync(String userId) => _service.save(CartModel(cartId: userId, userId: userId, items: items, totalAmount: total, updatedAt: DateTime.now()));
}
