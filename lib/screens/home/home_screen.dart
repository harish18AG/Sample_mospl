/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/luxury_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    return LuxuryScaffold(
      title: 'MOSPL',
      actions: [IconButton(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search)), IconButton(onPressed: () => Navigator.pushNamed(context, '/chatbot'), icon: const Icon(Icons.smart_toy_outlined))],
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Premium AI-integrated leather shopping', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text('Luxury wallets, belts, bags, jackets, shoes, and accessories in Indian Rupees.'),
          const SizedBox(height: 20),
          Wrap(spacing: 12, runSpacing: 12, children: [
            GoldButton(label: 'Categories', onPressed: () => Navigator.pushNamed(context, '/categories')),
            GoldButton(label: 'Offers', onPressed: () => Navigator.pushNamed(context, '/offers')),
            GoldButton(label: 'Admin', onPressed: () => Navigator.pushNamed(context, '/admin-login')),
          ]),
          const SizedBox(height: 24),
          Text('Featured leather products', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .68, crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemBuilder: (context, index) => ProductCard(product: products[index], onTap: () => Navigator.pushNamed(context, '/product-details'), onCart: () => context.read<CartProvider>().add(products[index])),
          ),
        ],
      ),
    );
  }
}
