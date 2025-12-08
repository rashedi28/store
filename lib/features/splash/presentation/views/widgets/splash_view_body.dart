import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../constants.dart';
import '../../../../../core/cubits/theme_cubit/theme_cubit.dart';
import '../../../../../core/services/firebase_auth_service.dart';
import '../../../../on_boarding/presentation/views/on_boarding_view.dart';
import '../../../../../core/services/shared_preferences_singleton.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../../auth/presentation/views/signin_view.dart';
import '../../../../main/presentation/views/main_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    // excuteNaviagtion();
    getTheme();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen.withScreenFunction(
      splash: Assets.imagesAppIcon,
      screenFunction: () async {
        return excuteNaviagtion();
      },
      backgroundColor: context.watch<ThemeCubit>().state == ThemeMode.light
          ? Colors.white
          : Colors.black26,
      splashTransition: SplashTransition.scaleTransition,
      // pageTransitionType: PageTransitionsBuilder,
    );
  }

  Widget excuteNaviagtion() {
    bool isOnBoardingViewSeen = Prefs.getBool(kIsOnBoardingViewSeen);
    if (isOnBoardingViewSeen) {
      var isSignedIn = FirebaseAuthService().isSignedIn();
      if (isSignedIn) {
        return MainView();
      } else {
        return SigninView();
      }
    } else {
      return OnBoardingView();
    }
  }

  void getTheme() {
    if (Prefs.getBool(kIsThemeLight) != null) {
      bool isThemeLight = Prefs.getBool(kIsThemeLight);
      if (isThemeLight) {
        context.read<ThemeCubit>().setTheme(ThemeMode.light);
      } else {
        context.read<ThemeCubit>().setTheme(ThemeMode.dark);
      }
    } else {
      Prefs.setBool(kIsThemeLight, true);
    }
  }
}
