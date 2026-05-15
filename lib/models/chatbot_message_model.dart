/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'model_utils.dart';

class ChatbotMessageModel {
  final String messageId;
  final String userId;
  final String sender;
  final String message;
  final DateTime? timestamp;

  const ChatbotMessageModel({required this.messageId, required this.userId, required this.sender, required this.message, this.timestamp});

  factory ChatbotMessageModel.fromMap(Map<String, dynamic> map) => ChatbotMessageModel(messageId: map['messageId'] ?? '', userId: map['userId'] ?? '', sender: map['sender'] ?? '', message: map['message'] ?? '', timestamp: dateFromJson(map['timestamp']));

  Map<String, dynamic> toMap() => {'messageId': messageId, 'userId': userId, 'sender': sender, 'message': message, 'timestamp': timestampFromDate(timestamp)};
}
