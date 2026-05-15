/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_runtime.dart';

class FirestoreService {
  final FirebaseFirestore? _injectedFirestore;
  FirestoreService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;

  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Stream<List<T>> collectionStream<T>(String path, T Function(Map<String, dynamic>) fromMap, {Query<Map<String, dynamic>> Function(CollectionReference<Map<String, dynamic>> ref)? queryBuilder}) {
    try {
      final ref = _db?.collection(path);
      if (ref == null) return Stream.value(<T>[]);
      final query = queryBuilder?.call(ref) ?? ref;
      return query.snapshots().map((snapshot) => snapshot.docs.map((doc) => fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<T>[]);
    }
  }

  Future<void> set(String collection, String id, Map<String, dynamic> data) async {
    try {
      await _db?.collection(collection).doc(id).set(data, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> delete(String collection, String id) async {
    try {
      await _db?.collection(collection).doc(id).delete();
    } catch (_) {}
  }
}
