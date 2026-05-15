/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../core/constants/formatters.dart';
import '../core/theme/app_theme.dart';
import '../models/models.dart';

class LuxuryScaffold extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;
  const LuxuryScaffold({super.key, required this.title, required this.child, this.actions});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), actions: actions),
    body: Container(
      decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).scaffoldBackgroundColor, AppColors.cream.withOpacity(.55)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: SafeArea(child: child),
    ),
  );
}

class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const GoldButton({super.key, required this.label, this.onPressed});
  @override
  Widget build(BuildContext context) => ElevatedButton.icon(onPressed: onPressed, icon: const Icon(Icons.shopping_bag_outlined), label: Text(label));
}

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;
  final VoidCallback? onCart;
  const ProductCard({super.key, required this.product, this.onTap, this.onCart});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: CachedNetworkImage(imageUrl: product.imageUrls.isEmpty ? '' : product.imageUrls.first, fit: BoxFit.cover, width: double.infinity, placeholder: (_, __) => const ShimmerBox(), errorWidget: (_, __, ___) => const Icon(Icons.image, size: 48))),
          Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Row(children: [Text(inr(product.price), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.coffee)), const Spacer(), IconButton(onPressed: onCart, icon: const Icon(Icons.add_shopping_cart))]),
          ])),
        ]),
      ),
    ),
  );
}

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({super.key});
  @override
  Widget build(BuildContext context) => Shimmer.fromColors(baseColor: Colors.brown.shade100, highlightColor: Colors.white, child: Container(color: Colors.brown.shade100));
}

class EmptyState extends StatelessWidget {
  final String title;
  final String message;
  const EmptyState({super.key, required this.title, required this.message});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.diamond_outlined, size: 52, color: AppColors.gold), const SizedBox(height: 12), Text(title, style: Theme.of(context).textTheme.headlineSmall), const SizedBox(height: 8), Text(message, textAlign: TextAlign.center)])));
}
