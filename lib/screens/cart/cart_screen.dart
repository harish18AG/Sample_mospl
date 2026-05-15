/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/formatters.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/luxury_widgets.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return LuxuryScaffold(title: 'Cart', child: cart.items.isEmpty ? const EmptyState(title: 'Your cart is empty', message: 'Add premium MOSPL leather products to begin checkout.') : ListView(padding: const EdgeInsets.all(20), children: [
      ...cart.items.map((e) => Card(child: ListTile(title: Text(e.name), subtitle: Text('${inr(e.price)} x ${e.quantity}'), trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => cart.remove(e.productId))))),
      const SizedBox(height: 16),
      Text('Total: ${inr(cart.total)}', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 16),
      GoldButton(label: 'Checkout', onPressed: () => Navigator.pushNamed(context, '/checkout')),
    ]));
  }
}
