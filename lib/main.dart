import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fruit_hub_ecommerce/core/routes/app_routes.dart';
import 'package:fruit_hub_ecommerce/core/routes/on_generate_route.dart';
import 'package:fruit_hub_ecommerce/firebase_options.dart';
import 'package:fruit_hub_ecommerce/generated/l10n.dart';

import 'core/di/setup_service_locator.dart';
import 'core/helper/my_bloc_observer.dart';
import 'core/services/shared_prefs_singleton.dart';
import 'core/utils/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  await PrefsSingleton.init();
  await setupServiceLocator();
   Bloc.observer = MyBlocObserver();
  runApp(const FruitsHub());
}


class FruitsHub extends StatelessWidget {
  const FruitsHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       theme: ThemeData(
        fontFamily: 'Cairo',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: generateRoute,
      locale: const Locale('ar'),
       localizationsDelegates: [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
    );
  }
}