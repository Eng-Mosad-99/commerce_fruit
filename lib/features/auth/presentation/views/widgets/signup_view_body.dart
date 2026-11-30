import 'package:flutter/material.dart';

import '../../../../../core/constants/constants.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/password_field.dart';
import 'have_an_account.dart';
import 'terms_and_conditions.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 24),
            CustomTextField(
              hintText: 'الاسم كامل',

              onSaved: (nameValue) {},
              textInputType: TextInputType.name,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              hintText: 'البريد الإلكتروني',
              onSaved: (emailValue) {},

              textInputType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            PasswordField(onSaved: (passwordValue) {}),
            const SizedBox(height: 16),
            TermsAndConditions(onChanged: (value) {}),
            const SizedBox(height: 30),
            CustomButtons(text: 'إنشاء حساب جديد', onPressed: () {}),
            const SizedBox(height: 25),
            const HaveAnAccount(),
          ],
        ),
      ),
    );
  }
}
