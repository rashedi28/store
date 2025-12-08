import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../utils/app_colors.dart';
import '../cubits/theme_cubit/theme_cubit.dart';

class ThemeWidget extends StatelessWidget {
  const ThemeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ThemeCubit>().toggleTheme();
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: ShapeDecoration(
          shape: OvalBorder(),
          color: AppColors.lightPrimaryColor,
        ),
        child: Icon(
          Icons.dark_mode_outlined,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
