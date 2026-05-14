import 'package:flutter/material.dart';
import '../screens/app_screens.dart';

class AppRoutes {
  static const splash = '/';
  static const home = '/home';

  static Map<String, WidgetBuilder> routes() => {
        splash: (_) => const SplashScreen(),
        home: (_) => const HomeScreen(),
        ...{for (final spec in screenCatalog) spec.route: (_) => PremiumFeatureScreen(spec: spec)},
      };
}
