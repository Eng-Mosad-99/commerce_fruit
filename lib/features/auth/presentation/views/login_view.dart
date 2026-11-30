import 'package:flutter/material.dart';
import 'package:fruit_hub_ecommerce/features/auth/presentation/views/widgets/login_view_body.dart';

import '../../../../core/widgets/build_appbar.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: buildAppBar(context: context, title: 'تسجيل الدخول'),
     body: LoginViewBody(),
    );
  }
}