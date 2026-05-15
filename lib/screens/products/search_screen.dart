/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../models/models.dart';
import '../../widgets/luxury_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  List<ProductModel> results = DummyData.products;
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  void runSearch(String value) => setState(() { final q = value.toLowerCase(); results = DummyData.products.where((p) => p.name.toLowerCase().contains(q) || p.categoryName.toLowerCase().contains(q) || p.description.toLowerCase().contains(q)).toList(); });
  @override
  Widget build(BuildContext context) => LuxuryScaffold(title: 'Search', child: ListView(padding: const EdgeInsets.all(16), children: [
    TextField(controller: controller, autofocus: true, onChanged: runSearch, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search wallets, belts, bags, leather care...')),
    const SizedBox(height: 16),
    ...results.map((p) => Card(child: ListTile(title: Text(p.name), subtitle: Text(p.categoryName), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.pushNamed(context, '/product-details')))),
  ]));
}
