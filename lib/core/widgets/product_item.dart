import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/main/presentation/views/product_details_view.dart';
import '../../features/main/presentation/cubits/cart_cubit/cart_cubit.dart';
import '../cubits/theme_cubit/theme_cubit.dart';
import '../entities/product_entity.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'custom_network_image.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.productEntity});

  final ProductEntity productEntity;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ProductDetailsView.routeName,
          arguments: {
            'productEntity': productEntity,
            'cartCubit': context.read<CartCubit>(),
          },
        );
      },
      child: Container(
        decoration: ShapeDecoration(
          // color: Color(0xFFF3F5F7),
          color: context.watch<ThemeCubit>().state == ThemeMode.light
              ? Colors.white
              : Colors.black26,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_outline),
              ),
            ),
            Positioned.fill(
              child: Column(
                children: [
                  SizedBox(height: 20),
                  productEntity.imageUrl != null
                      ? Flexible(
                          child: CustomNetworkImage(
                              imageUrl: productEntity.imageUrl!),
                        )
                      : Container(
                          color: Colors.grey,
                          width: 100,
                          height: 100,
                        ),
                  SizedBox(height: 24),
                  ListTile(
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
