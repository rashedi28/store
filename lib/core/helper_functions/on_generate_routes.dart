import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/features/main/presentation/cubits/cart_cubit/cart_cubit.dart';
import '../../features/auth/presentation/views/widgets/terms_and_conditions_view.dart';
import '../../features/main/domain/entites/cart_entity.dart';
import '../../features/auth/presentation/views/signin_view.dart';
import '../../features/auth/presentation/views/signup_view.dart';
import '../../features/main/presentation/views/best_selling_view.dart';
import '../../features/checkout/presentation/views/checkout_view.dart';
import '../../features/main/presentation/views/main_view.dart';
import '../../features/main/presentation/views/product_details_view.dart';
import '../../features/main/presentation/views/widgets/about_us_view.dart';
import '../../features/on_boarding/presentation/views/on_boarding_view.dart';
import '../../features/orders/presentation/views/orders_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../entities/product_entity.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeName:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case SigninView.routeName:
      return MaterialPageRoute(builder: (context) => const SigninView());
    case SignupView.routeName:
      return MaterialPageRoute(builder: (context) => const SignupView());
    case MainView.routeName:
      return MaterialPageRoute(builder: (context) => const MainView());
    case BestSellingView.routeName:
      return MaterialPageRoute(builder: (context) => const BestSellingView());
    case CheckoutView.routeName:
      return MaterialPageRoute(
        builder: (context) =>
            CheckoutView(cartEntity: settings.arguments as CartEntity),
      );
    case OrdersView.routeName:
      return MaterialPageRoute(builder: (context) => const OrdersView());
    case AboutUsView.routeName:
      return MaterialPageRoute(builder: (context) => const AboutUsView());
    case TermsAndConditionsView.routeName:
      return MaterialPageRoute(
          builder: (context) => const TermsAndConditionsView());
    case ProductDetailsView.routeName:
      final args = settings.arguments as Map;
      return MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: args['cartCubit'] as CartCubit,
          child: ProductDetailsView(
              productEntity: args['productEntity'] as ProductEntity),
        ),
      );
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
