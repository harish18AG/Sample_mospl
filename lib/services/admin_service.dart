/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class AdminService {
  final FirebaseFirestore? _injectedFirestore;
  AdminService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Future<bool> isAdmin(String uid) async {
    try {
      final db = _db;
      if (db == null) return uid == 'demo-admin';
      final byDoc = await db.collection(FirestoreCollections.admins).doc(uid).get();
      if (byDoc.exists && (byDoc.data()?['isActive'] ?? false) == true) return true;
      final snapshot = await db.collection(FirestoreCollections.admins).where('uid', isEqualTo: uid).where('isActive', isEqualTo: true).limit(1).get();
      return snapshot.docs.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Stream<List<OrderModel>> orders() {
    try {
      final db = _db;
      if (db == null) return Stream.value(<OrderModel>[]);
      return db.collection(FirestoreCollections.orders).snapshots().map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<OrderModel>[]);
    }
  }

  Future<Map<String, num>> analytics() async {
    try {
      final db = _db;
      if (db == null) return {'orders': 0, 'revenue': 0, 'customers': 0};
      final ordersSnapshot = await db.collection(FirestoreCollections.orders).get();
      final usersSnapshot = await db.collection(FirestoreCollections.users).get();
      final revenue = ordersSnapshot.docs.fold<num>(0, (value, doc) => value + ((doc.data()['totalAmount'] ?? 0) as num));
      return {'orders': ordersSnapshot.docs.length, 'revenue': revenue, 'customers': usersSnapshot.docs.length};
    } catch (_) {
      return {'orders': 0, 'revenue': 0, 'customers': 0};
    }
  }
}
