import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/features/auth/presentation/screens/splash_screen.dart';

class AppRoutes {
  static Route<dynamic> routes(RouteSettings settings) {
    late Widget widget;
    if (settings.name == SplashScreen.name) {
      widget = SplashScreen();
    }

    return MaterialPageRoute(builder: (ctx) => widget);
  }
}
