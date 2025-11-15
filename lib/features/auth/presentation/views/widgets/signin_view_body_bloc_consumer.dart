import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/custom_progress_hud.dart';
import '../../../../../core/widgets/error_bar.dart';
import '../../../../../core/widgets/success_bar.dart';
import '../../../../main/presentation/views/main_view.dart';
import '../../cubits/signin_cubit/signin_cubit.dart';
import 'signin_view_body.dart';

class SigninViewBodyBlocConsumer extends StatelessWidget {
  const SigninViewBodyBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SigninCubit, SigninState>(
      listener: (context, state) {
        if (state is SigninSuccess) {
          successBar(context, 'تم تسجيل الدخول بنجاح');
          Navigator.pushNamed(context, MainView.routeName);
        }
        if (state is SigninFailure) {
          errorBar(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is SigninLoading ? true : false,
          child: SigninViewBody(),
        );
      },
    );
  }
}
