import 'package:flutter/material.dart';
import '../utils/app_text_styles.dart';

AppBar customAppBar(context, {required String title}) {
  return AppBar(
    centerTitle: true,
    leading: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back_ios_new)),
    title: Text(
      title,
      style: TextStyles.bold19,
    ),
  );
}
