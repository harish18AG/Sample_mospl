/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class WishlistModel {
  final String wishlistId;
  final String userId;
  final List<String> productIds;
  final DateTime? updatedAt;

  const WishlistModel({required this.wishlistId, required this.userId, this.productIds = const [], this.updatedAt});

  factory WishlistModel.fromMap(Map<String, dynamic> map) => WishlistModel(wishlistId: map['wishlistId'] ?? '', userId: map['userId'] ?? '', productIds: List<String>.from(map['productIds'] ?? []), updatedAt: dateFromJson(map['updatedAt']));

  Map<String, dynamic> toMap() => {'wishlistId': wishlistId, 'userId': userId, 'productIds': productIds, 'updatedAt': timestampFromDate(updatedAt)};
}
