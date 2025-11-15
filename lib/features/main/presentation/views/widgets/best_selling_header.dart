import 'package:flutter/material.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../best_selling_products/presentation/views/best_selling_view.dart';

class BestSellingHeader extends StatelessWidget {
  const BestSellingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'الأكثر مبيعًا',
          style: TextStyles.bold16,
        ),
        Spacer(),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, BestSellingView.routeName),
          child: Text(
            'المزيد',
            style: TextStyles.regular13.copyWith(
              color: Color(0xFF949D9E),
            ),
          ),
        )
      ],
    );
  }
}
