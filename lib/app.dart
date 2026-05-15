/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'providers/admin_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/chatbot_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/order_provider.dart';
import 'providers/product_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/wishlist_provider.dart';
import 'services/admin_service.dart';
import 'services/cart_service.dart';
import 'services/chatbot_service.dart';
import 'services/firebase_auth_service.dart';
import 'services/notification_service.dart';
import 'services/order_service.dart';
import 'services/product_service.dart';
import 'services/wishlist_service.dart';

class MosplApp extends StatelessWidget {
  const MosplApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => MosplAuthProvider(FirebaseAuthService())),
        ChangeNotifierProvider(create: (_) => ProductProvider(ProductService())),
        ChangeNotifierProvider(create: (_) => CartProvider(CartService())),
        ChangeNotifierProvider(create: (_) => WishlistProvider(WishlistService())),
        ChangeNotifierProvider(create: (_) => OrderProvider(OrderService())),
        ChangeNotifierProvider(create: (_) => AdminProvider(AdminService())),
        ChangeNotifierProvider(create: (_) => NotificationProvider(NotificationService())),
        ChangeNotifierProvider(create: (_) => ChatbotProvider(ChatbotService())),
      ],
      child: Consumer<SettingsProvider>(builder: (context, settings, _) => MaterialApp(
        title: 'MOSPL',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
        initialRoute: AppRoutes.initial,
        routes: AppRoutes.routes,
      )),
    );
  }
}
