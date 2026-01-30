import 'package:flutter/material.dart';
import 'package:fruits_nutrition_app/core/routes/app_routes.dart';
import 'package:fruits_nutrition_app/core/routes/app_pages.dart';
import 'package:fruits_nutrition_app/features/home/presentation/pages/home_page.dart';
import 'package:fruits_nutrition_app/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppPages.onGenerateRoute,
    );
  }
}