import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/utils/assets.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {

   @override
  void initState() {
    super.initState();
    executeNavigation();
  }

  void executeNavigation() {
      Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: SvgPicture.asset(Assets.imagesPlanet),
        ),
        SvgPicture.asset(Assets.imagesPlanetLogo, fit: BoxFit.scaleDown),
        SvgPicture.asset(Assets.imagesPlanetCircle, fit: BoxFit.fill),
      ],
    );
  }
}
