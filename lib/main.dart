import 'package:flutter/material.dart';
import 'package:fruit_hub_ecommerce/core/routes/app_routes.dart';
import 'package:fruit_hub_ecommerce/core/routes/on_generate_route.dart';

void main() {
  runApp(const FruitsHub());
}


class FruitsHub extends StatelessWidget {
  const FruitsHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: generateRoute,
      initialRoute: AppRoutes.splash,
    );
  }
}