import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_hub_ecommerce/features/auth/presentation/managers/sign_in_cubit/sign_in_cubit.dart';
import 'package:fruit_hub_ecommerce/features/splash/splash_view.dart';

import '../../features/auth/presentation/managers/signup_cubit/sign_up_cubit.dart';
import '../../features/auth/presentation/views/login_view.dart';
import '../../features/auth/presentation/views/sign_up_view.dart';
import '../../features/onboarding/views/onboarding_view.dart';
import '../di/setup_service_locator.dart';
import 'app_routes.dart';

Route<dynamic>? generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.splash:
      return MaterialPageRoute(builder: (_) => SplashView());
    case AppRoutes.onboarding:
      return MaterialPageRoute(builder: (_) => const OnboardingView());
    case AppRoutes.login:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => getIt<SignInCubit>(),
          child: const LoginView(),
        ),
      );
    case AppRoutes.signUp:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (context) => getIt<SignUpCubit>(),
          child: const SignupView(),
        ),
      );
    default:
      return null;
  }
}
