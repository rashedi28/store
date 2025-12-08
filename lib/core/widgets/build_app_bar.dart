import 'package:flutter/material.dart';
import '../utils/app_text_styles.dart';
import 'theme_widget.dart';

AppBar buildAppBar(
  context, {
  required String title,
  bool showBackButton = true,
  bool showTheme = true,
}) {
  return AppBar(
    actions: [
      Visibility(
        visible: showTheme,
        child: ThemeWidget(),
      ),
    ],
    leading: Visibility(
      visible: showBackButton,
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new),
      ),
    ),
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    title: Text(
      title,
      style: TextStyles.bold19,
    ),
  );
}
