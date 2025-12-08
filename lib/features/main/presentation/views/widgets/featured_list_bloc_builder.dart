import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../../core/widgets/custom_error_widget.dart';
import 'featured_list.dart';

class FeaturedListBlocBuilder extends StatelessWidget {
  const FeaturedListBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsSuccess) {
          return FeaturedList(products: state.products);
        } else if (state is ProductsFailure) {
          return CustomErrorWidget(errMessage: state.errMessage);
        } else {
          return SizedBox();
        }
      },
    );
  }
}
