/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class ChatbotService {
  final FirebaseFirestore? _injectedFirestore;
  final _uuid = const Uuid();
  ChatbotService({FirebaseFirestore? firestore}) : _injectedFirestore = firestore;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;

  String localReply(String input) {
    final query = input.toLowerCase();
    if (query.contains('wallet') || query.contains('belt') || query.contains('bag') || query.contains('jacket') || query.contains('shoe')) return 'Jenny recommends browsing the matching MOSPL category and filtering by price, rating, and stock.';
    if (query.contains('care')) return 'Leather care tip: keep items dry, condition lightly, store in breathable cotton, and avoid harsh sunlight.';
    if (query.contains('order') || query.contains('track')) return 'Open My Orders to track live status: placed, packed, shipped, out for delivery, or delivered.';
    if (query.contains('return') || query.contains('refund')) return 'For returns and refunds, keep the product unused with tags and contact MOSPL support from Help & Support.';
    if (query.contains('offer') || query.contains('discount') || query.contains('coupon')) return 'Jenny found seasonal MOSPL offers on selected wallets, belts, bags, and accessories.';
    if (query.contains('cart') || query.contains('wishlist')) return 'I can help move items between wishlist and cart when the product is in stock.';
    return 'Hi, I am Jenny. I can help with product search, recommendations, leather care, orders, offers, returns, cart, wishlist, and support.';
  }

  Future<void> saveMessage({required String userId, required String sender, required String message}) async {
    try {
      final id = _uuid.v4();
      await _db?.collection(FirestoreCollections.chatbotMessages).doc(id).set(ChatbotMessageModel(messageId: id, userId: userId, sender: sender, message: message, timestamp: DateTime.now()).toMap());
    } catch (_) {}
  }

  Stream<List<ChatbotMessageModel>> messages(String userId) {
    try {
      final db = _db;
      if (db == null) return Stream.value(<ChatbotMessageModel>[]);
      return db.collection(FirestoreCollections.chatbotMessages).where('userId', isEqualTo: userId).orderBy('timestamp').snapshots().map((snapshot) => snapshot.docs.map((doc) => ChatbotMessageModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<ChatbotMessageModel>[]);
    }
  }
}
