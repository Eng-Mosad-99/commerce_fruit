import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../utils/assets.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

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
