/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../../widgets/luxury_widgets.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const title = 'Admin Dashboard';
    return LuxuryScaffold(
      title: title,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Hero(tag: title, child: Material(color: Colors.transparent, child: Text(title, style: Theme.of(context).textTheme.headlineMedium))),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Text('Manage MOSPL revenue, products, categories, orders, customers, reviews, stock, notifications, payments, performance.'))),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [
          GoldButton(label: 'Revenue', onPressed: () => Navigator.pushNamed(context, '/admin-revenue')),
          GoldButton(label: 'Sales', onPressed: () => Navigator.pushNamed(context, '/admin-sales-analytics')),
          GoldButton(label: 'Add product', onPressed: () => Navigator.pushNamed(context, '/admin-add-product')),
          ]),
        ],
      ),
    );
  }
}
