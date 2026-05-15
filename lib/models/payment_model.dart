/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class PaymentModel {
  final String paymentId;
  final String orderId;
  final String userId;
  final double amount;
  final String method;
  final String status;
  final String razorpayOrderId;
  final String razorpayPaymentId;
  final DateTime? createdAt;

  const PaymentModel({required this.paymentId, required this.orderId, required this.userId, required this.amount, this.method = 'razorpay', this.status = 'pending', this.razorpayOrderId = '', this.razorpayPaymentId = '', this.createdAt});

  factory PaymentModel.fromMap(Map<String, dynamic> map) => PaymentModel(paymentId: map['paymentId'] ?? '', orderId: map['orderId'] ?? '', userId: map['userId'] ?? '', amount: (map['amount'] ?? 0).toDouble(), method: map['method'] ?? 'razorpay', status: map['status'] ?? 'pending', razorpayOrderId: map['razorpayOrderId'] ?? '', razorpayPaymentId: map['razorpayPaymentId'] ?? '', createdAt: dateFromJson(map['createdAt']));

  Map<String, dynamic> toMap() => {'paymentId': paymentId, 'orderId': orderId, 'userId': userId, 'amount': amount, 'method': method, 'status': status, 'razorpayOrderId': razorpayOrderId, 'razorpayPaymentId': razorpayPaymentId, 'createdAt': timestampFromDate(createdAt)};
}
