import 'package:flutter/material.dart';
import 'package:fruit_hub_ecommerce/core/constants/constants.dart';
import 'package:fruit_hub_ecommerce/core/utils/app_colors.dart';
import 'package:fruit_hub_ecommerce/core/utils/assets.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/password_field.dart';


class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 24),
            CustomTextField(
              hintText: 'البريد الإلكتروني',
              textInputType: TextInputType.emailAddress,
              onSaved: (emailAddress) {
               
              },
            ),
            const SizedBox(height: 16),
            PasswordField(
              onSaved: (passwordValue) {
               
              },
            ),
            const SizedBox(height: 16),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                'نسيت كلمة المرور؟',
                style: TextStyles.semiBold13.copyWith(
                  color: AppColors.lightPrimaryColor,
                ),
              ),
            ),
            const SizedBox(height: 33),
            CustomButtons(
              text: 'تسجيل دخول',
              onPressed: () {
               
              },
            ),
           
          ],
        ),
      ),
    );
  }
}