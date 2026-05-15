/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class CartItemModel {
  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;

  const CartItemModel({required this.productId, required this.name, required this.price, this.imageUrl = '', this.quantity = 1});

  factory CartItemModel.fromMap(Map<String, dynamic> map) => CartItemModel(productId: map['productId'] ?? '', name: map['name'] ?? '', price: (map['price'] ?? 0).toDouble(), imageUrl: map['imageUrl'] ?? '', quantity: map['quantity'] ?? 1);

  Map<String, dynamic> toMap() => {'productId': productId, 'name': name, 'price': price, 'imageUrl': imageUrl, 'quantity': quantity};

  CartItemModel copyWith({int? quantity}) => CartItemModel(productId: productId, name: name, price: price, imageUrl: imageUrl, quantity: quantity ?? this.quantity);
}

class CartModel {
  final String cartId;
  final String userId;
  final List<CartItemModel> items;
  final double totalAmount;
  final DateTime? updatedAt;

  const CartModel({required this.cartId, required this.userId, this.items = const [], this.totalAmount = 0, this.updatedAt});

  factory CartModel.fromMap(Map<String, dynamic> map) => CartModel(cartId: map['cartId'] ?? '', userId: map['userId'] ?? '', items: (map['items'] as List? ?? []).map((e) => CartItemModel.fromMap(Map<String, dynamic>.from(e))).toList(), totalAmount: (map['totalAmount'] ?? 0).toDouble(), updatedAt: dateFromJson(map['updatedAt']));

  Map<String, dynamic> toMap() => {'cartId': cartId, 'userId': userId, 'items': items.map((e) => e.toMap()).toList(), 'totalAmount': totalAmount, 'updatedAt': timestampFromDate(updatedAt)};
}
