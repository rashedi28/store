import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../constants.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/errors/custom_exceptions.dart';
import '../../../../core/services/shared_preferences_singleton.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../models/user_model.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/firebase_auth_service.dart';
import '../../domain/entites/user_entity.dart';
import '../../domain/repos/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthService firebaseAuthService;
  final DatabaseService databaseService;

  AuthRepoImpl(
      {required this.databaseService, required this.firebaseAuthService});
  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword(
      String name, String email, String password) async {
    User? user;
    try {
      user = await firebaseAuthService.createUserWithEmailAndPassword(
          email: email, password: password);
      var userEntity = UserEntity(name: name, email: email, uId: user.uid);
      await addUserData(user: userEntity);
      return right(userEntity);
    } on CustomException catch (e) {
      await deleteUser(user);
      return left(ServerFailure(e.message));
    } catch (e) {
      await deleteUser(user);
      log('Exception in AuthRepoImpl.createUserWithEmailAndPassword : ${e.toString}');
      return left(
        ServerFailure('.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى'),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signinWithEmailAndPassword(
      String email, String password) async {
    try {
      var user = await firebaseAuthService.signinWithEmailAndPassword(
          email: email, password: password);
      var userEntity = await getUserData(uId: user.uid);
      await saveUserData(user: userEntity);
      return right(userEntity);
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log('Exception in AuthRepoImpl.signinWithEmailAndPassword : ${e.toString}');
      return left(
        ServerFailure('.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى'),
      );
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signinWithGoogle() async {
    User? user;
    try {
      user = await firebaseAuthService.signinWithGoogle();
      var userEntity = UserModel.fromFirebaseUser(user);
      await saveUserData(user: userEntity);
      var isUserExist = await databaseService.checkIfDataExist(
          path: BackendEndpoints.isUserExist, documentId: user.uid);
      if (isUserExist) {
        await getUserData(uId: user.uid);
      } else {
        await addUserData(user: userEntity);
      }
      return right(userEntity);
    } catch (e) {
      deleteUser(user);
      log('Exception in AuthRepoImpl.signinWithGoogle : ${e.toString}');
      return left(ServerFailure('.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى'));
    }
  }

  // @override
  // Future<Either<Failures, UserEntity>> signinWithFacebook() async {
  //   User? user;
  //   try {
  //     user = await firebaseAuthService.signinWithFacebook();
  //     var userEntity = UserModel.fromFirebaseUser(user);
  //     var isUserExist = await databaseService.isDataExist(
  //         path: BackendEndpoints.isUserExist, documentId: user.uid);
  //    if (isUserExist) {
  //       await getUserData(uId: user.uid);
  //     } else {
  //       await addUserData(user: userEntity);
  //     }
  //     return right(userEntity);
  //   } catch (e) {
  //     deleteUser(user);
  //     log('Exception in AuthRepoImpl.signinWithFacebook : ${e.toString}');
  //     return left(ServerFailure('.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى'));
  //   }
  // }

  @override
  Future addUserData({required UserEntity user}) async {
    await databaseService.addData(
        path: BackendEndpoints.addUserData,
        data: UserModel.fromUserEntity(user).toMap(),
        documentId: user.uId);
  }

  @override
  Future<UserEntity> getUserData({required String uId}) async {
    var userData = await databaseService.getData(
      path: BackendEndpoints.getUserData,
      documentId: uId,
    );
    return UserModel.fromJson(userData);
  }

  Future<void> deleteUser(User? user) async {
    if (user != null) {
      await firebaseAuthService.deleteUser();
    }
  }

  @override
  Future saveUserData({required UserEntity user}) async {
    var jsonData = jsonEncode(UserModel.fromUserEntity(user).toMap());
    await Prefs.setString(kUserData, jsonData);
  }
}
