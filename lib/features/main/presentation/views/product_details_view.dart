import 'package:flutter/material.dart';
import '../../../../core/entities/product_entity.dart';
import 'widgets/product_details_view_body.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key, required this.productEntity});

  static const String routeName = 'productDetailsView';
  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProductDetailsViewBody(
        productEntity: productEntity,
      ),
    );
  }
}
