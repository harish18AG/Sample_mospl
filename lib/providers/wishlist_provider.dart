/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/wishlist_service.dart';

class WishlistProvider extends ChangeNotifier {
  final WishlistService _service;
  final Set<String> productIds = {};
  WishlistProvider(this._service);
  bool contains(String id) => productIds.contains(id);
  void toggle(ProductModel product) { contains(product.productId) ? productIds.remove(product.productId) : productIds.add(product.productId); notifyListeners(); }
  Future<void> sync(String userId) => _service.save(WishlistModel(wishlistId: userId, userId: userId, productIds: productIds.toList(), updatedAt: DateTime.now()));
}
