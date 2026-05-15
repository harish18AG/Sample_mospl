/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../widgets/luxury_widgets.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final ids = context.watch<WishlistProvider>().productIds;
    final products = context.watch<ProductProvider>().products.where((p) => ids.contains(p.productId)).toList();
    return LuxuryScaffold(title: 'Wishlist', child: products.isEmpty ? const EmptyState(title: 'No wishlist items', message: 'Tap the heart on MOSPL leather products to save them here.') : GridView.builder(padding: const EdgeInsets.all(16), itemCount: products.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .68, crossAxisSpacing: 12, mainAxisSpacing: 12), itemBuilder: (context, i) => ProductCard(product: products[i], onTap: () => Navigator.pushNamed(context, '/product-details'), onCart: () => context.read<CartProvider>().add(products[i]))));
  }
}
