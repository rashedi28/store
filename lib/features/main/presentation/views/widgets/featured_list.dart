import 'package:flutter/widgets.dart';
import '../../../../../core/entities/product_entity.dart';
import 'featured_item.dart';

class FeaturedList extends StatelessWidget {
  const FeaturedList({super.key, required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(products.length, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FeaturedItem(productEntity: products[index]),
          );
        }),
      ),
    );
  }
}
