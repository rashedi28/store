import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/cart_cubit/cart_cubit.dart';
import 'cart_header.dart';
import '../../../../../constants.dart';
import '../../../../../core/widgets/build_app_bar.dart';
import 'cart_items_list.dart';
import 'custom_cart_button.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: kTopPadding),
                    buildAppBar(
                      context,
                      title: 'السلة',
                      showBackButton: false,
                    ),
                    SizedBox(height: 16),
                    const CartHeader(),
                    SizedBox(height: 12),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: context.read<CartCubit>().cartEntity.cartItems.isEmpty
                    ? SizedBox()
                    : CustomDivider(),
              ),
              CartItemsList(
                cartItems: context.watch<CartCubit>().cartEntity.cartItems,
              ),
              SliverToBoxAdapter(
                child: context.read<CartCubit>().cartEntity.cartItems.isEmpty
                    ? SizedBox()
                    : CustomDivider(),
              ),
            ],
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.sizeOf(context).height * .07,
            child: CustomCartButton(),
          ),
        ],
      ),
    );
  }
}
