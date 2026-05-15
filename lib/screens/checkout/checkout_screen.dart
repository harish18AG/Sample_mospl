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

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final shipping = cart.total > 5000 ? 0 : 99;
    final grand = cart.total + shipping;
    return LuxuryScaffold(title: 'Checkout', child: ListView(padding: const EdgeInsets.all(20), children: [
      Text('Order Summary', style: Theme.of(context).textTheme.headlineSmall),
      ...cart.items.map((item) => ListTile(title: Text(item.name), subtitle: Text('${item.quantity} x ${inr(item.price)}'))),
      const Divider(),
      ListTile(title: const Text('Subtotal'), trailing: Text(inr(cart.total))),
      ListTile(title: const Text('Shipping'), trailing: Text(inr(shipping))),
      ListTile(title: const Text('Grand total'), trailing: Text(inr(grand), style: const TextStyle(fontWeight: FontWeight.bold))),
      GoldButton(label: 'Manage address', onPressed: () => Navigator.pushNamed(context, '/addresses')),
      const SizedBox(height: 8),
      GoldButton(label: 'Pay with Razorpay test', onPressed: () => Navigator.pushNamed(context, '/razorpay-payment')),
    ]));
  }
}
