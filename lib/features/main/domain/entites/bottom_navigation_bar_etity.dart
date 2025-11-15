import '../../../../core/utils/app_images.dart';

class BottomNavigationBarEtity {
  final String activeImage;
  final String inActiveImage;
  final String name;

  BottomNavigationBarEtity(
      {required this.activeImage,
      required this.inActiveImage,
      required this.name});
}

List<BottomNavigationBarEtity> get bottomNavigationBarItems => [
      BottomNavigationBarEtity(
          activeImage: Assets.imagesBoldHome,
          inActiveImage: Assets.imagesOutlineHome,
          name: 'الرئيسية'),
      BottomNavigationBarEtity(
          activeImage: Assets.imagesBoldProducts,
          inActiveImage: Assets.imagesOutlineProducts,
          name: 'المنتجات'),
      BottomNavigationBarEtity(
          activeImage: Assets.imagesBoldShoppingCart,
          inActiveImage: Assets.imagesOutlineShoppingCart,
          name: 'سلة التسوق'),
      BottomNavigationBarEtity(
          activeImage: Assets.imagesBoldUser,
          inActiveImage: Assets.imagesOutlineUser,
          name: 'حسابي'),
    ];
