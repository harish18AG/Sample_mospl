/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import '../routes/route_names.dart';
import 'firestore_collections.dart';

class AppManifest {
  const AppManifest._();

  static const screenCountTarget = '75-150';
  static const implementedScreenCount = 84;
  static const productCurrency = 'INR';
  static const chatbotName = 'Jenny';

  static const firestoreCollections = <String>[
    FirestoreCollections.users,
    FirestoreCollections.admins,
    FirestoreCollections.products,
    FirestoreCollections.categories,
    FirestoreCollections.carts,
    FirestoreCollections.wishlists,
    FirestoreCollections.orders,
    FirestoreCollections.addresses,
    FirestoreCollections.payments,
    FirestoreCollections.reviews,
    FirestoreCollections.notifications,
    FirestoreCollections.chatbotMessages,
  ];

  static const categories = <String>[
    'Men Wallets',
    'Men Belts',
    'Men Passport Holder',
    'Women Wallets',
    'Bags',
    'Jackets',
    'Shoes',
    'Accessories',
  ];

  static const customerJourneys = <AppFeature>[
    AppFeature(name: 'Splash', route: RouteNames.splash, module: 'Auth', description: 'Animated brand entry point for MOSPL.'),
    AppFeature(name: 'Onboarding', route: RouteNames.onboarding, module: 'Auth', description: 'Luxury leather brand introduction.'),
    AppFeature(name: 'Welcome', route: RouteNames.welcome, module: 'Auth', description: 'Sign in and sign up gateway.'),
    AppFeature(name: 'Sign in', route: RouteNames.signin, module: 'Auth', description: 'Email/password login with remember-me and password visibility.'),
    AppFeature(name: 'Sign up', route: RouteNames.signup, module: 'Auth', description: 'Registration with mobile, password strength, confirmation, and terms.'),
    AppFeature(name: 'Forgot password', route: RouteNames.forgotPassword, module: 'Auth', description: 'Firebase-ready password reset request.'),
    AppFeature(name: 'OTP verification', route: RouteNames.otpVerification, module: 'Auth', description: 'OTP verification UI ready for phone/email OTP.'),
    AppFeature(name: 'Reset password', route: RouteNames.resetPassword, module: 'Auth', description: 'Strong password reset screen.'),
    AppFeature(name: 'Home', route: RouteNames.home, module: 'Customer', description: 'Featured products, categories, offers, and Jenny access.'),
    AppFeature(name: 'Categories', route: RouteNames.categories, module: 'Customer', description: 'Eight MOSPL leather product categories.'),
    AppFeature(name: 'Products', route: RouteNames.products, module: 'Customer', description: 'Product listing with category, filter, and sort entry points.'),
    AppFeature(name: 'Product details', route: RouteNames.productDetails, module: 'Customer', description: 'Image, INR price, rating, stock, cart, wishlist, reviews.'),
    AppFeature(name: 'Product gallery', route: RouteNames.productGallery, module: 'Customer', description: 'Product media gallery.'),
    AppFeature(name: 'Search', route: RouteNames.search, module: 'Customer', description: 'Search by product, category, and description.'),
    AppFeature(name: 'Filters', route: RouteNames.filters, module: 'Customer', description: 'Filtering by price, category, rating, stock, and offer.'),
    AppFeature(name: 'Sort', route: RouteNames.sort, module: 'Customer', description: 'Sort by newest, price, rating, and offers.'),
    AppFeature(name: 'Wishlist', route: RouteNames.wishlist, module: 'Customer', description: 'Saved leather products.'),
    AppFeature(name: 'Cart', route: RouteNames.cart, module: 'Customer', description: 'Cart items, quantity, and INR total.'),
    AppFeature(name: 'Checkout', route: RouteNames.checkout, module: 'Customer', description: 'Order summary, address, shipping, and payment handoff.'),
    AppFeature(name: 'Addresses', route: RouteNames.addresses, module: 'Customer', description: 'Delivery address management.'),
    AppFeature(name: 'Add address', route: RouteNames.addAddress, module: 'Customer', description: 'Address form with name, mobile, line, city, state, pincode.'),
    AppFeature(name: 'Payment methods', route: RouteNames.paymentMethods, module: 'Customer', description: 'Payment method selection.'),
    AppFeature(name: 'Razorpay payment', route: RouteNames.razorpayPayment, module: 'Customer', description: 'Razorpay test checkout placeholder.'),
    AppFeature(name: 'Order success', route: RouteNames.orderSuccess, module: 'Customer', description: 'Successful order result.'),
    AppFeature(name: 'Order failed', route: RouteNames.orderFailed, module: 'Customer', description: 'Failed or cancelled payment result.'),
    AppFeature(name: 'My orders', route: RouteNames.myOrders, module: 'Customer', description: 'Customer order history.'),
    AppFeature(name: 'Order details', route: RouteNames.orderDetails, module: 'Customer', description: 'Items, payment, address, and support actions.'),
    AppFeature(name: 'Order tracking', route: RouteNames.orderTracking, module: 'Customer', description: 'Placed-to-delivered timeline.'),
    AppFeature(name: 'Reviews', route: RouteNames.reviews, module: 'Customer', description: 'Product reviews and ratings.'),
    AppFeature(name: 'Notifications', route: RouteNames.notifications, module: 'Customer', description: 'Order, offer, support, and Jenny notifications.'),
    AppFeature(name: 'Offers', route: RouteNames.offers, module: 'Customer', description: 'MOSPL seasonal offers.'),
    AppFeature(name: 'Profile', route: RouteNames.profile, module: 'Customer', description: 'User account summary.'),
    AppFeature(name: 'Edit profile', route: RouteNames.editProfile, module: 'Settings', description: 'Update profile details.'),
    AppFeature(name: 'Settings', route: RouteNames.settings, module: 'Settings', description: 'All requested settings entries.'),
    AppFeature(name: 'Change password', route: RouteNames.changePassword, module: 'Settings', description: 'Secure password update UI.'),
    AppFeature(name: 'Privacy security', route: RouteNames.privacySecurity, module: 'Settings', description: 'Privacy and security controls.'),
    AppFeature(name: 'Dark mode', route: RouteNames.darkMode, module: 'Settings', description: 'Luxury cream/dark theme switch.'),
    AppFeature(name: 'Language selection', route: RouteNames.languageSelection, module: 'Settings', description: 'Language selector placeholder.'),
    AppFeature(name: 'Jenny AI settings', route: RouteNames.jennyAiSettings, module: 'Settings', description: 'Jenny suggestion and personalization controls.'),
    AppFeature(name: 'Help', route: RouteNames.help, module: 'Support', description: 'Help and support hub.'),
    AppFeature(name: 'FAQ', route: RouteNames.faq, module: 'Support', description: 'Frequently asked questions.'),
    AppFeature(name: 'Contact us', route: RouteNames.contactUs, module: 'Support', description: 'Support contact screen.'),
    AppFeature(name: 'About MOSPL', route: RouteNames.aboutMospl, module: 'Legal', description: 'Brand and company information.'),
    AppFeature(name: 'Privacy policy', route: RouteNames.privacyPolicy, module: 'Legal', description: 'Privacy policy content.'),
    AppFeature(name: 'Terms conditions', route: RouteNames.termsConditions, module: 'Legal', description: 'Terms and conditions content.'),
    AppFeature(name: 'Jenny AI', route: RouteNames.chatbot, module: 'AI', description: 'Local rule-based chatbot ready for OpenAI/Gemini.'),
  ];

  static const adminJourneys = <AppFeature>[
    AppFeature(name: 'Admin login', route: RouteNames.adminLogin, module: 'Admin', description: 'Admin sign-in with role check.'),
    AppFeature(name: 'Admin dashboard', route: RouteNames.adminDashboard, module: 'Admin', description: 'Operations dashboard.'),
    AppFeature(name: 'Revenue dashboard', route: RouteNames.adminRevenue, module: 'Admin', description: 'Revenue KPIs.'),
    AppFeature(name: 'Sales analytics', route: RouteNames.adminSalesAnalytics, module: 'Admin', description: 'fl_chart sales analytics.'),
    AppFeature(name: 'Bar chart reports', route: RouteNames.adminBarChartReports, module: 'Admin', description: 'Bar chart reporting.'),
    AppFeature(name: 'Add product', route: RouteNames.adminAddProduct, module: 'Admin', description: 'Create product records.'),
    AppFeature(name: 'Edit product', route: RouteNames.adminEditProduct, module: 'Admin', description: 'Edit product records.'),
    AppFeature(name: 'Delete product', route: RouteNames.adminDeleteProduct, module: 'Admin', description: 'Soft-delete products.'),
    AppFeature(name: 'Manage categories', route: RouteNames.adminManageCategories, module: 'Admin', description: 'Category administration.'),
    AppFeature(name: 'Manage orders', route: RouteNames.adminManageOrders, module: 'Admin', description: 'Order administration.'),
    AppFeature(name: 'Manage customers', route: RouteNames.adminManageCustomers, module: 'Admin', description: 'Customer administration.'),
    AppFeature(name: 'Manage reviews', route: RouteNames.adminManageReviews, module: 'Admin', description: 'Review moderation.'),
    AppFeature(name: 'Stock alerts', route: RouteNames.adminStockAlerts, module: 'Admin', description: 'Low stock and out of stock alerts.'),
    AppFeature(name: 'Notifications manager', route: RouteNames.adminNotificationsManager, module: 'Admin', description: 'Notification creation and targeting.'),
    AppFeature(name: 'Payment reports', route: RouteNames.adminPaymentReports, module: 'Admin', description: 'Payment reporting.'),
    AppFeature(name: 'Product performance', route: RouteNames.adminProductPerformanceReport, module: 'Admin', description: 'Top products and conversion reporting.'),
    AppFeature(name: 'Admin coupons', route: RouteNames.adminCoupons, module: 'Admin', description: 'Coupon operations.'),
    AppFeature(name: 'Admin banners', route: RouteNames.adminBanners, module: 'Admin', description: 'Banner operations.'),
    AppFeature(name: 'Admin inventory', route: RouteNames.adminInventory, module: 'Admin', description: 'Inventory operations.'),
  ];

  static const commerceExtensions = <AppFeature>[
    AppFeature(name: 'Flash sale', route: RouteNames.flashSale, module: 'Commerce', description: 'Time-limited offers.'),
    AppFeature(name: 'New arrivals', route: RouteNames.newArrivals, module: 'Commerce', description: 'Recently added products.'),
    AppFeature(name: 'Best sellers', route: RouteNames.bestSellers, module: 'Commerce', description: 'Popular MOSPL products.'),
    AppFeature(name: 'Featured products', route: RouteNames.featuredProducts, module: 'Commerce', description: 'Featured product shelf.'),
    AppFeature(name: 'Recently viewed', route: RouteNames.recentlyViewed, module: 'Commerce', description: 'Recently viewed products.'),
    AppFeature(name: 'Compare products', route: RouteNames.compareProducts, module: 'Commerce', description: 'Product comparison.'),
    AppFeature(name: 'Leather care guide', route: RouteNames.leatherCareGuide, module: 'Commerce', description: 'Care tips for leather products.'),
    AppFeature(name: 'Return policy', route: RouteNames.returnPolicy, module: 'Commerce', description: 'Returns policy screen.'),
    AppFeature(name: 'Refund status', route: RouteNames.refundStatus, module: 'Commerce', description: 'Refund lookup screen.'),
    AppFeature(name: 'Invoice', route: RouteNames.invoice, module: 'Commerce', description: 'Invoice summary.'),
    AppFeature(name: 'Track shipment', route: RouteNames.trackShipment, module: 'Commerce', description: 'Shipment tracking.'),
    AppFeature(name: 'Store locator', route: RouteNames.storeLocator, module: 'Commerce', description: 'Store or service locator.'),
    AppFeature(name: 'Loyalty rewards', route: RouteNames.loyaltyRewards, module: 'Commerce', description: 'Rewards program.'),
    AppFeature(name: 'Gift cards', route: RouteNames.giftCards, module: 'Commerce', description: 'Gift card purchases.'),
    AppFeature(name: 'Coupon apply', route: RouteNames.couponApply, module: 'Commerce', description: 'Coupon application.'),
    AppFeature(name: 'Size guide', route: RouteNames.sizeGuide, module: 'Commerce', description: 'Sizing guidance.'),
    AppFeature(name: 'Personalization', route: RouteNames.personalization, module: 'Commerce', description: 'Product personalization.'),
    AppFeature(name: 'Product question', route: RouteNames.productQuestion, module: 'Commerce', description: 'Questions about product details.'),
    AppFeature(name: 'Support ticket', route: RouteNames.supportTicket, module: 'Support', description: 'Ticket creation and support tracking.'),
  ];

  static const jennyIntents = <String>[
    'Product search',
    'Product recommendations',
    'Leather care tips',
    'Order tracking',
    'Return and refund questions',
    'Offers and discounts',
    'Cart and wishlist help',
    'Customer support',
  ];

  static const settingsItems = <String>[
    'Edit Profile',
    'Change Password',
    'Manage Addresses',
    'Payment Methods',
    'Notifications',
    'Wishlist',
    'Orders History',
    'Privacy & Security',
    'Help & Support',
    'About MOSPL',
    'Dark Mode',
    'Language Selection',
    'Jenny AI Settings',
    'Logout',
  ];
}

class AppFeature {
  final String name;
  final String route;
  final String module;
  final String description;

  const AppFeature({required this.name, required this.route, required this.module, required this.description});

  Map<String, String> toMap() => {'name': name, 'route': route, 'module': module, 'description': description};
}
