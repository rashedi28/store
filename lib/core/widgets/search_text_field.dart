import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/theme_cubit/theme_cubit.dart';
import '../utils/app_text_styles.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 9,
            offset: Offset(0, 2),
            spreadRadius: 0,
          )
        ],
      ),
      child: TextField(
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          suffixIcon: SizedBox(
            width: 20,
            child: Center(child: Icon(Icons.search)),
          ),
          hintText: 'ابحث عن .....',
          hintStyle: TextStyles.regular13
              .copyWith(color: Colors.grey), // Color(0xFF949D9E)),
          filled: true,
          // fillColor: Colors.white,
          border: buildBorder(context),
          enabledBorder: buildBorder(context),
          focusedBorder: buildBorder(context),
        ),
      ),
    );
  }

  OutlineInputBorder buildBorder(BuildContext context) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(
        width: 1,
        color: context.watch<ThemeCubit>().state == ThemeMode.light
            ? Colors.white70
            : Colors.black,
      ),
    );
  }
}
