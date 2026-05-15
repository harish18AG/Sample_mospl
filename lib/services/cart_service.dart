/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class CartService {
  final FirebaseFirestore? _injectedFirestore;
  CartService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Stream<CartModel?> cart(String userId) {
    try {
      final db = _db;
      if (db == null) return Stream.value(null);
      return db.collection(FirestoreCollections.carts).doc(userId).snapshots().map((doc) => doc.exists ? CartModel.fromMap(doc.data()!) : null);
    } catch (_) {
      return Stream.value(null);
    }
  }

  Future<void> save(CartModel cart) async {
    try {
      await _db?.collection(FirestoreCollections.carts).doc(cart.userId).set(cart.toMap(), SetOptions(merge: true));
    } catch (_) {}
  }
}
