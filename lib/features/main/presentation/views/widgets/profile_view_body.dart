import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/cubits/theme_cubit/theme_cubit.dart';
import '../../../../../core/widgets/build_app_bar.dart';
import '../../../../orders/presentation/views/orders_view.dart';
import 'about_us_view.dart';
import 'profile_item.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              SizedBox(
                height: 16,
              ),
              buildAppBar(
                context,
                title: 'حسابي',
                showTheme: false,
                showBackButton: false,
              ),
              SwitchListTile(
                secondary: Icon(
                  Icons.dark_mode_outlined,
                  size: 26,
                  color: AppColors.primaryColor,
                ),
                activeColor: Color(0xFF447D9B),
                title: const Text("الوضع المظلم"),
                value: context.watch<ThemeCubit>().state == ThemeMode.dark,
                onChanged: (bool value) {
                  context.read<ThemeCubit>().toggleTheme();
                },
              ),
              ProfileItem(
                title: 'طلباتي',
                icon: Icons.shopping_cart_outlined,
                onTap: () {
                  Navigator.pushNamed(context, OrdersView.routeName);
                },
              ),
              ProfileItem(
                title: 'من نحن',
                icon: Icons.info_outlined,
                onTap: () {
                  Navigator.pushNamed(context, AboutUsView.routeName);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
