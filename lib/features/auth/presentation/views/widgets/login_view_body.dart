import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fruit_hub_ecommerce/core/constants/constants.dart';
import 'package:fruit_hub_ecommerce/core/utils/app_colors.dart';
import 'package:fruit_hub_ecommerce/core/utils/assets.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../core/widgets/password_field.dart';
import 'dont_have_account.dart';
import 'or_divider.dart';
import 'social_login.dart';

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
              onSaved: (emailAddress) {},
            ),
            const SizedBox(height: 16),
            PasswordField(onSaved: (passwordValue) {}),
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
            CustomButtons(text: 'تسجيل دخول', onPressed: () {}),
            const SizedBox(height: 33),
            const DontHaveAnAccount(),
            const SizedBox(height: 33),
            const OrDivider(),
            const SizedBox(height: 16),
            SocialLogin(
              title: 'تسجيل بواسطة جوجل',
              image: Assets.imagesGoogleIcon,
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            Platform.isIOS
                ? Column(
                    children: [
                      SocialLogin(
                        title: 'تسجيل بواسطة أبل',
                        image: Assets.imagesAppleIcon,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                    ],
                  )
                : const SizedBox.shrink(),

            SocialLogin(
              title: 'تسجيل بواسطة فيسبوك',
              image: Assets.imagesFacebookIcon,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
