import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'terms_and_conditions_view.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import 'custom_check_box.dart';

class TermsAndConditions extends StatefulWidget {
  const TermsAndConditions({super.key, required this.onChanged});
  final ValueChanged<bool> onChanged;
  @override
  State<TermsAndConditions> createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions> {
  bool isTermsAccepted = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Transform.scale(
        //   scale: 1.5,
        //   child: Checkbox(
        //     value: false,
        //     onChanged: (value) {},
        //   ),
        // ),
        CustomCheckBox(
          onChecked: (value) {
            isTermsAccepted = value;
            widget.onChanged(value);
            setState(() {});
          },
          isChecked: isTermsAccepted,
        ),
        SizedBox(width: 16),
        Expanded(
          child: Text.rich(
            TextSpan(children: [
              TextSpan(
                text: 'من خلال إنشاء حساب ، فإنك توافق على  ',
                style: TextStyles.semiBold13.copyWith(color: Color(0xFF949D9E)),
              ),
              TextSpan(
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.pushNamed(
                        context, TermsAndConditionsView.routeName);
                  },
                text: 'الشروط والأحكام الخاصة بنا',
                style: TextStyles.semiBold13
                    .copyWith(color: AppColors.lightPrimaryColor),
              ),
            ]),
          ),
        )
      ],
    );
  }
}
