import 'package:flutter/material.dart';
import 'package:fruit_hub_ecommerce/features/splash/splash_view.dart';

import 'app_routes.dart';

Route<dynamic>? generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.splash:
      return MaterialPageRoute(builder: (_) => SplashView());
 
    default:
      return null;
  }
}