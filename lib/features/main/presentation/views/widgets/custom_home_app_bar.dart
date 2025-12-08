import 'package:flutter/material.dart';
import '../../../../../core/helper_functions/get_user.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../core/widgets/theme_widget.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(0),
      leading: Image.asset(Assets.imagesProfileImage),
      title: Text(
        'مرحبا ..!',
        style: TextStyles.regular16.copyWith(
          color: Color(0xFF949D9E),
        ),
      ),
      subtitle: Text(
        getUser().name,
        // 'صلح هذا',
        style: TextStyles.bold16,
      ),
      trailing: ThemeWidget(),
    );
  }
}
