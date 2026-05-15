/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../../widgets/luxury_widgets.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const title = 'My Orders';
    return LuxuryScaffold(
      title: title,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Hero(tag: title, child: Material(color: Colors.transparent, child: Text(title, style: Theme.of(context).textTheme.headlineMedium))),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Text('View current and past MOSPL orders.'))),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [
          GoldButton(label: 'Order details', onPressed: () => Navigator.pushNamed(context, '/order-details')),
          GoldButton(label: 'Tracking', onPressed: () => Navigator.pushNamed(context, '/order-tracking')),
          ]),
        ],
      ),
    );
  }
}
