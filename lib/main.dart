import 'package:flutter/material.dart';
import 'features/splash/splash_view.dart';

void main() {
  runApp(const FruitsHub());
}


class FruitsHub extends StatelessWidget {
  const FruitsHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}