import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/constants.dart';
import '../../../../../core/cubits/theme_cubit/theme_cubit.dart';
import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_network_image.dart';
import '../../cubits/cart_cubit/cart_cubit.dart';

class ProductDetailsViewBody extends StatelessWidget {
  const ProductDetailsViewBody({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                height: MediaQuery.sizeOf(context).height / 2,
                decoration: BoxDecoration(
                  color: context.watch<ThemeCubit>().state == ThemeMode.light
                      ? Color(0xFFE0E0E0)
                      : Color(0xFF333333),

                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(190),
                      bottomRight: Radius.circular(190)),
                  // Radius.circular(150),
                ),
                child: Center(
                  child: productEntity.imageUrl != null
                      ? CustomNetworkImage(imageUrl: productEntity.imageUrl!)
                      : Container(
                          color: Colors.grey,
                          width: 200,
                          height: 200,
                        ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ListTile(
                title: Text(
                  productEntity.name,
                  style: TextStyles.semiBold16,
                ),
                subtitle: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${productEntity.price} ريال',
                        style: TextStyles.bold13.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                      ),
                      TextSpan(
                        text: ' / ',
                        style: TextStyles.bold13.copyWith(
                          color: AppColors.lightSecondaryColor,
                        ),
                      ),
                      TextSpan(
                        text: 'الكيلو',
                        style: TextStyles.semiBold13.copyWith(
                          color: AppColors.lightSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                trailing: GestureDetector(
                  onTap: () {
                    context.read<CartCubit>().addProduct(productEntity);
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: kHorizintalPadding),
                child: Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 22),
                    SizedBox(width: 5),
                    Text("4.5 (30+)",
                        style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizintalPadding,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Text(
                      productEntity.description,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: MediaQuery.sizeOf(context).height * .07,
          child: CustomButton(
            text: 'أضف الى السلة',
            onPressed: () {
              context.read<CartCubit>().addProduct(productEntity);
            },
          ),
        ),
      ],
    );
  }
}
