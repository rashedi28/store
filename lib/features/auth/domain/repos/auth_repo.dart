import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entites/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword(
      String name, String email, String password);

  Future<Either<Failures, UserEntity>> signinWithEmailAndPassword(
      String email, String password);

  Future<Either<Failures, UserEntity>> signinWithGoogle();

  // Future<Either<Failures, UserEntity>> signinWithFacebook();

  Future addUserData({required UserEntity user});
  Future saveUserData({required UserEntity user});
  Future<UserEntity> getUserData({required String uId});
}
