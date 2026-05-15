/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../core/constants/app_constants.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class PaymentService {
  final FirebaseFirestore? _injectedFirestore;
  Razorpay? _razorpay;
  PaymentService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  void configure({required Function(PaymentSuccessResponse) onSuccess, required Function(PaymentFailureResponse) onError, required Function(ExternalWalletResponse) onWallet}) {
    try {
      _razorpay = Razorpay()
        ..on(Razorpay.EVENT_PAYMENT_SUCCESS, onSuccess)
        ..on(Razorpay.EVENT_PAYMENT_ERROR, onError)
        ..on(Razorpay.EVENT_EXTERNAL_WALLET, onWallet);
    } catch (_) {}
  }

  void openCheckout({required num amount, required String name, required String email, required String mobile}) {
    try {
      _razorpay?.open({'key': AppConstants.razorpayTestKey, 'amount': (amount * 100).round(), 'name': 'MOSPL', 'description': 'Premium leather purchase', 'prefill': {'contact': mobile, 'email': email}});
    } catch (_) {}
  }

  Future<void> savePayment(PaymentModel payment) async {
    try {
      await _db?.collection(FirestoreCollections.payments).doc(payment.paymentId).set(payment.toMap());
    } catch (_) {}
  }

  void dispose() {
    try {
      _razorpay?.clear();
    } catch (_) {}
  }
}
