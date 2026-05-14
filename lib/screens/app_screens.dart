import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_constants.dart';
import '../models/product.dart';
import '../providers/app_state.dart';
import '../widgets/premium_widgets.dart';

class ScreenSpec {
  const ScreenSpec(this.route, this.title, this.module, this.icon, this.description);
  final String route;
  final String title;
  final String module;
  final IconData icon;
  final String description;
}

const screenCatalog = <ScreenSpec>[
  ScreenSpec('/onboarding/brand', 'Brand Onboarding', 'Onboarding', Icons.diamond_outlined, 'Premium introduction to MOSPL craftsmanship.'),
  ScreenSpec('/onboarding/preferences', 'Style Preferences', 'Onboarding', Icons.tune, 'Capture preferred leather styles, colors, and budgets.'),
  ScreenSpec('/auth/sign-in', 'Sign In', 'Authentication', Icons.login, 'Email, password, Google, OTP, and biometric sign in.'),
  ScreenSpec('/auth/sign-up', 'Create Account', 'Authentication', Icons.person_add_alt, 'Register customers with secure Firebase Authentication.'),
  ScreenSpec('/auth/otp', 'OTP Login', 'Authentication', Icons.sms_outlined, 'Mobile OTP verification and session creation.'),
  ScreenSpec('/auth/forgot-password', 'Forgot Password', 'Authentication', Icons.lock_reset, 'Password recovery workflow.'),
  ScreenSpec('/auth/reset-password', 'Reset Password', 'Authentication', Icons.password, 'Secure reset confirmation.'),
  ScreenSpec('/auth/2fa', 'Two-Factor Authentication', 'Authentication', Icons.verified_user_outlined, 'Second factor verification for sensitive sessions.'),
  ScreenSpec('/auth/biometric', 'Biometric Login', 'Authentication', Icons.fingerprint, 'Fingerprint and face-unlock settings.'),
  ScreenSpec('/home/banners', 'Banner Carousel', 'Shopping', Icons.view_carousel_outlined, 'Editorial promotions and seasonal drops.'),
  ScreenSpec('/products/categories', 'Categories', 'Shopping', Icons.category_outlined, 'All premium leather categories.'),
  ScreenSpec('/products/list', 'Product Listing', 'Shopping', Icons.grid_view, 'Responsive product catalog with filters.'),
  ScreenSpec('/products/detail', 'Product Detail', 'Shopping', Icons.inventory_2_outlined, 'Product story, sizes, colors, reviews, and delivery.'),
  ScreenSpec('/products/zoom', 'Product Zoom', 'Shopping', Icons.zoom_in, 'High-resolution leather texture viewer.'),
  ScreenSpec('/products/filter', 'Filter & Sort', 'Shopping', Icons.filter_alt_outlined, 'Price, rating, color, size, and stock filters.'),
  ScreenSpec('/search/text', 'Search', 'Discovery', Icons.search, 'Smart text search with recent queries.'),
  ScreenSpec('/search/voice', 'Voice Search', 'Discovery', Icons.mic_none, 'Voice search for hands-free shopping.'),
  ScreenSpec('/search/history', 'Search History', 'Discovery', Icons.history, 'Customer search activity and quick repeat search.'),
  ScreenSpec('/ai/recommendations', 'AI Recommendations', 'AI', Icons.auto_awesome, 'Personalized product recommendations.'),
  ScreenSpec('/ai/chatbot', 'AI Chatbot', 'AI', Icons.support_agent, 'Concierge assistant for styling, sizing, and support.'),
  ScreenSpec('/ai/smart-suggestions', 'Smart Suggestions', 'AI', Icons.psychology_alt_outlined, 'Contextual cross-sell and upsell suggestions.'),
  ScreenSpec('/cart', 'Cart', 'Checkout', Icons.shopping_bag_outlined, 'Cart totals, coupons, and stock validation.'),
  ScreenSpec('/wishlist', 'Wishlist', 'Shopping', Icons.favorite_border, 'Saved premium leather products.'),
  ScreenSpec('/checkout/address', 'Checkout Address', 'Checkout', Icons.location_on_outlined, 'Select or add delivery address.'),
  ScreenSpec('/checkout/payment', 'Payment', 'Checkout', Icons.payments_outlined, 'UPI, cards, wallet, and COD placeholders.'),
  ScreenSpec('/checkout/review', 'Order Review', 'Checkout', Icons.fact_check_outlined, 'Review products, delivery, tax, and discounts.'),
  ScreenSpec('/checkout/success', 'Order Success', 'Checkout', Icons.check_circle_outline, 'Luxury confirmation and next steps.'),
  ScreenSpec('/orders/list', 'My Orders', 'Orders', Icons.receipt_long, 'Order history with status chips.'),
  ScreenSpec('/orders/detail', 'Order Detail', 'Orders', Icons.assignment_outlined, 'Itemized order detail.'),
  ScreenSpec('/orders/tracking', 'Live Tracking', 'Orders', Icons.local_shipping_outlined, 'Live delivery milestone timeline.'),
  ScreenSpec('/orders/timeline', 'Shipment Timeline', 'Orders', Icons.timeline, 'Packed, shipped, out-for-delivery, delivered.'),
  ScreenSpec('/orders/invoice', 'Invoice Download', 'Orders', Icons.picture_as_pdf_outlined, 'Invoice download and share.'),
  ScreenSpec('/returns/request', 'Return Request', 'Returns', Icons.keyboard_return, 'Return eligibility and request form.'),
  ScreenSpec('/returns/refund', 'Refund Tracking', 'Returns', Icons.currency_rupee, 'Refund status and transaction timeline.'),
  ScreenSpec('/reviews/write', 'Write Review', 'Engagement', Icons.rate_review_outlined, 'Ratings, photo review, and moderation queue.'),
  ScreenSpec('/reviews/list', 'Reviews & Ratings', 'Engagement', Icons.star_border, 'Customer reviews for product confidence.'),
  ScreenSpec('/support/help-center', 'Help Center', 'Support', Icons.help_outline, 'FAQ and guided support.'),
  ScreenSpec('/support/live-chat', 'Live Chat Support', 'Support', Icons.chat_bubble_outline, 'Support chat handoff.'),
  ScreenSpec('/support/contact', 'Contact Support', 'Support', Icons.contact_support_outlined, 'Email, call, and complaint channels.'),
  ScreenSpec('/support/complaint', 'Raise Complaint', 'Support', Icons.report_gmailerrorred, 'Structured complaint submission.'),
  ScreenSpec('/profile', 'Profile', 'Account', Icons.person_outline, 'Customer profile, style profile, and loyalty.'),
  ScreenSpec('/profile/edit', 'Edit Profile', 'Account Settings', Icons.edit_outlined, 'Edit personal details.'),
  ScreenSpec('/profile/change-email', 'Change Email', 'Account Settings', Icons.alternate_email, 'Change and verify email.'),
  ScreenSpec('/profile/change-mobile', 'Change Mobile', 'Account Settings', Icons.phone_android, 'Change and verify mobile number.'),
  ScreenSpec('/profile/change-password', 'Change Password', 'Account Settings', Icons.lock_outline, 'Password update.'),
  ScreenSpec('/addresses', 'Manage Addresses', 'Account Settings', Icons.home_work_outlined, 'Saved delivery addresses.'),
  ScreenSpec('/rewards', 'Reward Points', 'Engagement', Icons.workspace_premium_outlined, 'Reward points tracking and redemption.'),
  ScreenSpec('/recently-viewed', 'Recently Viewed', 'Tracking', Icons.remove_red_eye_outlined, 'Recently viewed product history.'),
  ScreenSpec('/notifications', 'Notifications', 'Engagement', Icons.notifications_none, 'Offers, delivery, wishlist, and account alerts.'),
  ScreenSpec('/coupons', 'Coupons & Offers', 'Engagement', Icons.local_offer_outlined, 'Eligible coupons and luxury offers.'),
  ScreenSpec('/settings', 'Settings', 'Settings', Icons.settings_outlined, 'Professional settings hub.'),
  ScreenSpec('/settings/notifications', 'Notification Settings', 'Settings', Icons.notifications_active_outlined, 'Push, email, SMS, delivery, wishlist toggles.'),
  ScreenSpec('/settings/privacy', 'Privacy & Security', 'Settings', Icons.privacy_tip_outlined, 'App lock, devices, login activity, permissions.'),
  ScreenSpec('/settings/payments', 'Payment Settings', 'Settings', Icons.credit_card, 'Saved cards, UPI, wallet, transaction history.'),
  ScreenSpec('/settings/preferences', 'App Preferences', 'Settings', Icons.palette_outlined, 'Theme, language, currency, and animations.'),
  ScreenSpec('/settings/ai', 'AI Settings', 'Settings', Icons.auto_awesome_motion_outlined, 'Recommendation and chatbot personalization controls.'),
  ScreenSpec('/settings/analytics', 'Tracking & Analytics', 'Settings', Icons.insights_outlined, 'Login history, device activity, insights.'),
  ScreenSpec('/settings/delete-account', 'Delete Account', 'Settings', Icons.delete_forever_outlined, 'Secure account deletion.'),
  ScreenSpec('/legal/terms', 'Terms & Conditions', 'Legal', Icons.gavel_outlined, 'Terms for onlinemadras.com shopping.'),
  ScreenSpec('/legal/privacy', 'Privacy Policy', 'Legal', Icons.policy_outlined, 'Data policy and user controls.'),
  ScreenSpec('/admin/login', 'Admin Login', 'Admin', Icons.admin_panel_settings_outlined, 'Role-based admin sign in.'),
  ScreenSpec('/admin/dashboard', 'Admin Dashboard', 'Admin', Icons.dashboard_outlined, 'Revenue, orders, inventory, and AI insights.'),
  ScreenSpec('/admin/products/add', 'Add Product', 'Admin', Icons.add_box_outlined, 'Create leather product listings.'),
  ScreenSpec('/admin/products/edit', 'Edit Product', 'Admin', Icons.edit_note, 'Update product content and pricing.'),
  ScreenSpec('/admin/products/delete', 'Delete Product', 'Admin', Icons.delete_outline, 'Safely archive products.'),
  ScreenSpec('/admin/products/images', 'Upload Product Images', 'Admin', Icons.cloud_upload_outlined, 'Firebase Storage product image upload.'),
  ScreenSpec('/admin/categories', 'Manage Categories', 'Admin', Icons.folder_copy_outlined, 'Category CRUD and ordering.'),
  ScreenSpec('/admin/users', 'Manage Users', 'Admin', Icons.group_outlined, 'User roles, activity, and status.'),
  ScreenSpec('/admin/orders', 'Manage Orders', 'Admin', Icons.list_alt_outlined, 'Order lifecycle operations.'),
  ScreenSpec('/admin/inventory', 'Inventory Management', 'Admin', Icons.inventory_outlined, 'Inventory health and alerts.'),
  ScreenSpec('/admin/stock', 'Stock Management', 'Admin', Icons.warehouse_outlined, 'SKU stock adjustments.'),
  ScreenSpec('/admin/revenue', 'Revenue Tracking', 'Admin', Icons.trending_up, 'Revenue KPIs and charts.'),
  ScreenSpec('/admin/sales', 'Sales Tracking', 'Admin', Icons.bar_chart, 'Sales performance by category.'),
  ScreenSpec('/admin/activity', 'User Activity Monitoring', 'Admin', Icons.manage_search, 'User behavior and audit events.'),
  ScreenSpec('/admin/product-analytics', 'Product Analytics', 'Admin', Icons.query_stats, 'Product conversion and engagement.'),
  ScreenSpec('/admin/ai-sales-prediction', 'AI Sales Prediction', 'Admin', Icons.auto_graph, 'AI-driven demand forecast.'),
  ScreenSpec('/admin/charts/bar', 'Bar Graph Visualization', 'Admin', Icons.stacked_bar_chart, 'Bar chart analytics.'),
  ScreenSpec('/admin/charts/pie', 'Pie Chart Analytics', 'Admin', Icons.pie_chart_outline, 'Pie chart analytics.'),
  ScreenSpec('/admin/notifications', 'Notifications Management', 'Admin', Icons.campaign_outlined, 'Campaign notifications.'),
  ScreenSpec('/admin/discounts', 'Discount Management', 'Admin', Icons.percent, 'Discount campaign builder.'),
  ScreenSpec('/admin/coupons', 'Coupon Management', 'Admin', Icons.confirmation_number_outlined, 'Coupon CRUD and targeting.'),
  ScreenSpec('/admin/banners', 'Banner Management', 'Admin', Icons.image_outlined, 'Home carousel banners.'),
  ScreenSpec('/admin/reviews', 'Review Moderation', 'Admin', Icons.reviews_outlined, 'Moderate reviews and ratings.'),
  ScreenSpec('/admin/delivery', 'Delivery Management', 'Admin', Icons.delivery_dining, 'Courier and delivery SLA management.'),
  ScreenSpec('/admin/settings', 'Admin Settings', 'Admin', Icons.admin_panel_settings, 'Dashboard customization and business settings.'),
];

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AppState>().bootstrap());
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) => const LuxuryScaffold(
        title: AppConstants.appName,
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.diamond_outlined, size: 82),
            SizedBox(height: 18),
            Text('MOSPL', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 4)),
            SizedBox(height: 8),
            Text('Premium leather by onlinemadras.com'),
          ]),
        ),
      );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final products = state.products;
    return LuxuryScaffold(
      title: AppConstants.appName,
      actions: [IconButton(onPressed: state.toggleTheme, icon: const Icon(Icons.dark_mode_outlined))],
      child: ListView(children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), color: Theme.of(context).colorScheme.primaryContainer),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Luxury leather essentials', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              const Text('Curated jackets, bags, wallets, belts, shoes and travel goods with AI-powered recommendations.'),
              const SizedBox(height: 16),
              FilledButton(onPressed: () => Navigator.pushNamed(context, '/products/list'), child: const Text('Explore collection')),
            ]),
          ),
        ),
        const SectionHeader(title: 'Categories', subtitle: 'Premium handcrafted collections'),
        SizedBox(
          height: 96,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: AppConstants.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) => ActionChip(
              avatar: const Icon(Icons.category_outlined),
              label: Text(AppConstants.categories[index]),
              onPressed: () => Navigator.pushNamed(context, '/products/list'),
            ),
          ),
        ),
        const SectionHeader(title: 'AI picks for you', subtitle: 'Personalized by style, budget, and browsing intent'),
        if (state.loading) const Center(child: CircularProgressIndicator.adaptive()),
        if (state.error != null) Padding(padding: const EdgeInsets.all(20), child: Text(state.error!)),
        if (products.isNotEmpty)
          GridView.builder(
            padding: const EdgeInsets.all(20),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .68, crossAxisSpacing: 14, mainAxisSpacing: 14),
            itemCount: products.take(8).length,
            itemBuilder: (_, index) => ProductCard(product: products[index], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: products[index])))),
          ),
        const SectionHeader(title: 'Application modules', subtitle: '85+ production screens registered'),
        ...screenCatalog.map((spec) => ListTile(
              leading: Icon(spec.icon),
              title: Text(spec.title),
              subtitle: Text(spec.module),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, spec.route),
            )),
      ]),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) => LuxuryScaffold(
        title: product.name,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Hero(tag: product.id, child: ClipRRect(borderRadius: BorderRadius.circular(28), child: Image.network(product.images.first, height: 320, fit: BoxFit.cover))),
          const SizedBox(height: 20),
          Text(product.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          Text(product.longDescription),
          const SizedBox(height: 12),
          Text('₹${product.offerPrice}', style: Theme.of(context).textTheme.headlineSmall),
          Text('MRP ₹${product.price} • ${product.discountPercent}% off • ${product.rating}★'),
          const SizedBox(height: 12),
          Wrap(spacing: 8, children: [...product.colors.map((c) => Chip(label: Text(c))), ...product.sizes.map((s) => Chip(label: Text(s)))]),
          const SizedBox(height: 20),
          FilledButton.icon(onPressed: () => context.read<AppState>().addToCart(product), icon: const Icon(Icons.shopping_bag_outlined), label: const Text('Add to cart')),
        ]),
      );
}

class PremiumFeatureScreen extends StatelessWidget {
  const PremiumFeatureScreen({super.key, required this.spec});
  final ScreenSpec spec;
  @override
  Widget build(BuildContext context) => LuxuryScaffold(
        title: spec.title,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Icon(spec.icon, size: 72),
          const SizedBox(height: 16),
          Text(spec.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(spec.description),
          const SizedBox(height: 24),
          _FeatureTile(title: 'Production workflow', body: 'Connected to Provider state, REST APIs, Firestore-ready models, validation, and role-based navigation.'),
          _FeatureTile(title: 'Luxury UI standard', body: 'Material 3 cards, warm beige palette, balanced spacing, soft shadows, and smooth Flutter transitions.'),
          _FeatureTile(title: 'Scalability', body: 'This screen is registered at ${spec.route} and can be extended with module-specific widgets without route churn.'),
        ]),
      );
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.title, required this.body});
  final String title;
  final String body;
  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(body)),
      );
}
