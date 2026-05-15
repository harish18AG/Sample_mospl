/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../core/constants/firestore_collections.dart';
import '../models/models.dart';
import 'firebase_runtime.dart';

class NotificationService {
  final FirebaseFirestore? _injectedFirestore;
  final FirebaseMessaging? _injectedMessaging;
  NotificationService({FirebaseFirestore? firestore, FirebaseMessaging? messaging}) : _injectedFirestore = firestore, _injectedMessaging = messaging;
  FirebaseFirestore? get _db => _injectedFirestore ?? FirebaseRuntime.firestore;
  FirebaseMessaging? get _messaging => _injectedMessaging ?? FirebaseRuntime.messaging;

  Future<String?> prepareFcm() async {
    try {
      await _messaging?.requestPermission();
      return await _messaging?.getToken();
    } catch (_) {
      return null;
    }
  }

  Stream<List<NotificationModel>> notifications(String userId) {
    try {
      final db = _db;
      if (db == null) return Stream.value(<NotificationModel>[]);
      return db.collection(FirestoreCollections.notifications).where('userId', isEqualTo: userId).orderBy('createdAt', descending: true).snapshots().map((snapshot) => snapshot.docs.map((doc) => NotificationModel.fromMap(doc.data())).toList());
    } catch (_) {
      return Stream.value(<NotificationModel>[]);
    }
  }

  Future<void> save(NotificationModel notification) async {
    try {
      await _db?.collection(FirestoreCollections.notifications).doc(notification.notificationId).set(notification.toMap());
    } catch (_) {}
  }
}
