import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/fruit/presentation/pages/fruit_page.dart';

class AppPages {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
        );

      case AppRoutes.fruit:
        final fruitName = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => FruitPage(fruitName: fruitName),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('No route found')),
          ),
        );
    }
  }
}
