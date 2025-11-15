import 'package:flutter/material.dart';
import '../../../domain/repos/auth_repo.dart';
import '../../../domain/entites/user_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
  SigninCubit(this.authRepo) : super(SigninInitial());
  final AuthRepo authRepo;

  Future<void> signinWithEmailAndPassword(String email, String password) async {
    emit(SigninLoading());
    final result = await authRepo.signinWithEmailAndPassword(email, password);
    result.fold(
      (failure) => emit(SigninFailure(message: failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity: userEntity)),
    );
  }

  Future<void> signinWithGoogle() async {
    emit(SigninLoading());
    final result = await authRepo.signinWithGoogle();
    result.fold(
      (failure) => emit(SigninFailure(message: failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity: userEntity)),
    );
  }

  // Future<void> signinWithFacebook() async {
  //   emit(SigninLoading());
  //   final result = await authRepo.signinWithFacebook();
  //   result.fold(
  //     (failure) => emit(SigninFailure(message: failure.message)),
  //     (userEntity) => emit(SigninSuccess(userEntity: userEntity)),
  //   );
  // }
}
