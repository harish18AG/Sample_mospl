/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class NotificationModel {
  final String notificationId;
  final String userId;
  final String title;
  final String message;
  final String type;
  final bool isRead;
  final DateTime? createdAt;

  const NotificationModel({required this.notificationId, required this.userId, required this.title, required this.message, this.type = 'general', this.isRead = false, this.createdAt});

  factory NotificationModel.fromMap(Map<String, dynamic> map) => NotificationModel(notificationId: map['notificationId'] ?? '', userId: map['userId'] ?? '', title: map['title'] ?? '', message: map['message'] ?? '', type: map['type'] ?? 'general', isRead: map['isRead'] ?? false, createdAt: dateFromJson(map['createdAt']));

  Map<String, dynamic> toMap() => {'notificationId': notificationId, 'userId': userId, 'title': title, 'message': message, 'type': type, 'isRead': isRead, 'createdAt': timestampFromDate(createdAt)};
}
