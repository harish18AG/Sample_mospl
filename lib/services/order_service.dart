/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class OrderService {
  final FirebaseFirestore? _injectedFirestore;
  OrderService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Stream<List<OrderModel>> userOrders(String userId) {
    try {
      final db = _db;
      if (db == null) return Stream.value(<OrderModel>[]);
      return db.collection(FirestoreCollections.orders).where('userId', isEqualTo: userId).orderBy('createdAt', descending: true).snapshots().map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<OrderModel>[]);
    }
  }

  Stream<List<OrderModel>> allOrders() {
    try {
      final db = _db;
      if (db == null) return Stream.value(<OrderModel>[]);
      return db.collection(FirestoreCollections.orders).orderBy('createdAt', descending: true).snapshots().map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<OrderModel>[]);
    }
  }

  Future<void> placeOrder(OrderModel order) async {
    try {
      await _db?.collection(FirestoreCollections.orders).doc(order.orderId).set(order.toMap());
    } catch (_) {}
  }

  Future<void> updateStatus(String orderId, String status) async {
    try {
      await _db?.collection(FirestoreCollections.orders).doc(orderId).update({'orderStatus': status, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (_) {}
  }
}
