import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../signup_view.dart';

class DoesNotHaveAnAccount extends StatelessWidget {
  const DoesNotHaveAnAccount({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: [
        TextSpan(
          text: 'لا تمتلك حساب؟ ',
          style: TextStyles.semiBold16.copyWith(color: Color(0xFF949D9E)),
        ),
        TextSpan(
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              Navigator.pushNamed(context, SignupView.routeName);
            },
          text: 'قم بإنشاء حساب',
          style: TextStyles.semiBold16.copyWith(color: AppColors.primaryColor),
        ),
      ]),
    );
  }
}
