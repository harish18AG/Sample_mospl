/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../services/chatbot_service.dart';

class ChatbotProvider extends ChangeNotifier {
  final ChatbotService _service;
  final List<ChatbotMessageModel> messages = [];
  ChatbotProvider(this._service);
  Future<void> send(String userId, String text) async { final now = DateTime.now(); messages.add(ChatbotMessageModel(messageId: const Uuid().v4(), userId: userId, sender: 'user', message: text, timestamp: now)); final reply = _service.localReply(text); messages.add(ChatbotMessageModel(messageId: const Uuid().v4(), userId: userId, sender: 'Jenny', message: reply, timestamp: now)); notifyListeners(); await _service.saveMessage(userId: userId, sender: 'user', message: text); await _service.saveMessage(userId: userId, sender: 'Jenny', message: reply); }
}
