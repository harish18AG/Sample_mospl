/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/luxury_widgets.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final categories = context.watch<ProductProvider>().categories;
    return LuxuryScaffold(title: 'Categories', child: GridView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.05, crossAxisSpacing: 14, mainAxisSpacing: 14),
      itemBuilder: (context, i) => Card(child: InkWell(onTap: () => Navigator.pushNamed(context, '/products'), borderRadius: BorderRadius.circular(24), child: Padding(padding: const EdgeInsets.all(18), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.category_outlined), const SizedBox(height: 12), Text(categories[i].name, textAlign: TextAlign.center)])))),
    ));
  }
}
