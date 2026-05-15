/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/constants/firestore_collections.dart';
import '../data/dummy_data.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class ProductService {
  final FirebaseFirestore? _injectedFirestore;
  ProductService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;

  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  Stream<List<ProductModel>> products({String? categoryName}) {
    try {
      final db = _db;
      if (db == null) {
        final fallback = categoryName == null || categoryName.isEmpty ? DummyData.products : DummyData.products.where((p) => p.categoryName == categoryName).toList();
        return Stream.value(fallback);
      }
      Query<Map<String, dynamic>> query = db.collection(FirestoreCollections.products).where('isActive', isEqualTo: true);
      if (categoryName != null && categoryName.isNotEmpty) query = query.where('categoryName', isEqualTo: categoryName);
      return query.snapshots().map((snapshot) => snapshot.docs.map((doc) => ProductModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(DummyData.products);
    }
  }

  Future<List<ProductModel>> search(String term) async {
    try {
      final q = term.trim().toLowerCase();
      if (q.isEmpty) return DummyData.products;
      return DummyData.products.where((p) => p.name.toLowerCase().contains(q) || p.categoryName.toLowerCase().contains(q) || p.description.toLowerCase().contains(q)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveProduct(ProductModel product) async {
    try {
      await _db?.collection(FirestoreCollections.products).doc(product.productId).set(product.toMap(), SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> deleteProduct(String id) async {
    try {
      await _db?.collection(FirestoreCollections.products).doc(id).update({'isActive': false, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (_) {}
  }
}
