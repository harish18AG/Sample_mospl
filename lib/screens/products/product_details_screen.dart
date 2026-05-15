/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/formatters.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../widgets/luxury_widgets.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>().products.first;
    final wished = context.watch<WishlistProvider>().contains(product.productId);
    return LuxuryScaffold(title: 'Product Details', actions: [IconButton(onPressed: () => context.read<WishlistProvider>().toggle(product), icon: Icon(wished ? Icons.favorite : Icons.favorite_border))], child: ListView(padding: const EdgeInsets.all(20), children: [
      ClipRRect(borderRadius: BorderRadius.circular(28), child: AspectRatio(aspectRatio: 1.1, child: CachedNetworkImage(imageUrl: product.imageUrls.isEmpty ? '' : product.imageUrls.first, fit: BoxFit.cover, placeholder: (_, __) => const ShimmerBox(), errorWidget: (_, __, ___) => const Icon(Icons.image, size: 64)))),
      const SizedBox(height: 20),
      Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 8),
      Row(children: [Text(inr(product.price), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(width: 8), if (product.oldPrice > 0) Text(inr(product.oldPrice), style: const TextStyle(decoration: TextDecoration.lineThrough)), const Spacer(), const Icon(Icons.star, color: Colors.amber), Text('${product.rating}')]),
      const SizedBox(height: 12),
      Text(product.description),
      const SizedBox(height: 12),
      if (product.specifications.isNotEmpty) ...[
        Text('Specifications', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        ...product.specifications.entries.map((entry) => ListTile(dense: true, contentPadding: EdgeInsets.zero, title: Text(entry.key), trailing: SizedBox(width: 160, child: Text(entry.value, textAlign: TextAlign.end)))),
        const SizedBox(height: 8),
      ],
      if (product.sourceUrl.isNotEmpty) SelectableText('Source: ${product.sourceUrl}', style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 12),
      Chip(label: Text('${product.stock} in stock')),
      const SizedBox(height: 20),
      GoldButton(label: 'Add to cart', onPressed: () => context.read<CartProvider>().add(product)),
      const SizedBox(height: 8),
      OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/product-gallery'), child: const Text('View gallery')),
      OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/reviews'), child: const Text('Reviews')),
    ]));
  }
}
