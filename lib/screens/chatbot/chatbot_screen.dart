/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/chatbot_provider.dart';
import '../../widgets/luxury_widgets.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});
  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final controller = TextEditingController();
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final bot = context.watch<ChatbotProvider>();
    return LuxuryScaffold(title: 'Jenny AI', child: Column(children: [
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: bot.messages.length, itemBuilder: (context, i) { final m = bot.messages[i]; final user = m.sender == 'user'; return Align(alignment: user ? Alignment.centerRight : Alignment.centerLeft, child: Card(child: Padding(padding: const EdgeInsets.all(12), child: Text('${m.sender}: ${m.message}')))); })),
      Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Ask Jenny about products, leather care, orders...'))), IconButton(icon: const Icon(Icons.send), onPressed: () { final text = controller.text.trim(); if (text.isNotEmpty) { context.read<ChatbotProvider>().send('demo', text); controller.clear(); } })])),
    ]));
  }
}
