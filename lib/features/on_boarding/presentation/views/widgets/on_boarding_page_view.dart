import 'package:flutter/material.dart';

import '../../../../../core/utils/app_images.dart';
import '../../../../../core/utils/app_text_styles.dart';
import 'page_view_item.dart';

class OnBoardingPageView extends StatelessWidget {
  const OnBoardingPageView({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      children: [
        PageViewItem(
          isVisible: true,
          image: Assets.imagesOnPoardingViewImage1,
          subtitle:
              'اختيارك الأول للتسوّق الإلكتروني! نقدّم لك منتجات عالية الجودة بأسعار تنافسية وتجربة مريحة تجعل كل عملية شراء متعة حقيقية.',
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'مرحبًا بك',
                style: TextStyles.bold23,
              ),
            ],
          ),
        ),
        PageViewItem(
          isVisible: false,
          image: Assets.imagesOnPoardingViewImage2,
          subtitle:
              'تسوّق بسهولة وراحة تامة! اكتشف تشكيلة واسعة من المنتجات التي تناسب جميع احتياجاتك، واستمتع بتجربة تسوّق فريدة وسلسة  في أي وقت ومن أي مكان.',
          title: Text(
            'ابحث وتسوق',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 23,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w700,
              height: 0,
            ),
          ),
        ),
      ],
    );
  }
}
