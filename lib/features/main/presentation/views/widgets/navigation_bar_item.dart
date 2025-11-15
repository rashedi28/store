import 'package:flutter/material.dart';
import '../../../domain/entites/bottom_navigation_bar_etity.dart';
import 'active_item.dart';
import 'in_active_item.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem(
      {super.key,
      required this.isSelected,
      required this.bottomNavigationBarEtity});
  final bool isSelected;
  final BottomNavigationBarEtity bottomNavigationBarEtity;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? ActiveItem(
            text: bottomNavigationBarEtity.name,
            image: bottomNavigationBarEtity.activeImage,
          )
        : InAactiveItem(
            image: bottomNavigationBarEtity.inActiveImage,
          );
  }
}
