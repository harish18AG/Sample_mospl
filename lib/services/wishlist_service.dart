/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class WishlistService {
  final FirebaseFirestore? _injectedFirestore;
  WishlistService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Stream<WishlistModel?> wishlist(String userId) {
    try {
      final db = _db;
      if (db == null) return Stream.value(null);
      return db.collection(FirestoreCollections.wishlists).doc(userId).snapshots().map((doc) => doc.exists ? WishlistModel.fromMap(doc.data()!) : null);
    } catch (_) {
      return Stream.value(null);
    }
  }

  Future<void> save(WishlistModel wishlist) async {
    try {
      await _db?.collection(FirestoreCollections.wishlists).doc(wishlist.userId).set(wishlist.toMap(), SetOptions(merge: true));
    } catch (_) {}
  }
}
