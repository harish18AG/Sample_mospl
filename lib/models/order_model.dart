/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'address_model.dart';
import 'cart_model.dart';
import 'model_utils.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final List<CartItemModel> items;
  final double totalAmount;
  final String paymentStatus;
  final String orderStatus;
  final AddressModel? shippingAddress;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderModel({required this.orderId, required this.userId, this.items = const [], this.totalAmount = 0, this.paymentStatus = 'pending', this.orderStatus = 'placed', this.shippingAddress, this.createdAt, this.updatedAt});

  factory OrderModel.fromMap(Map<String, dynamic> map) => OrderModel(orderId: map['orderId'] ?? '', userId: map['userId'] ?? '', items: (map['items'] as List? ?? []).map((e) => CartItemModel.fromMap(Map<String, dynamic>.from(e))).toList(), totalAmount: (map['totalAmount'] ?? 0).toDouble(), paymentStatus: map['paymentStatus'] ?? 'pending', orderStatus: map['orderStatus'] ?? 'placed', shippingAddress: map['shippingAddress'] == null ? null : AddressModel.fromMap(Map<String, dynamic>.from(map['shippingAddress'])), createdAt: dateFromJson(map['createdAt']), updatedAt: dateFromJson(map['updatedAt']));

  Map<String, dynamic> toMap() => {'orderId': orderId, 'userId': userId, 'items': items.map((e) => e.toMap()).toList(), 'totalAmount': totalAmount, 'paymentStatus': paymentStatus, 'orderStatus': orderStatus, 'shippingAddress': shippingAddress?.toMap(), 'createdAt': timestampFromDate(createdAt), 'updatedAt': timestampFromDate(updatedAt)};
}
