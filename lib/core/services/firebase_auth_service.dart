import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../errors/custom_exceptions.dart';

class FirebaseAuthService {
  Future<User> createUserWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log('Exception in FirebaseAuthService.createUserWithEmailAndPassword : ${e.toString} and code is ${e.code}');
      if (e.code == 'weak-password') {
        throw CustomException(message: '.كلمة المرور ضعيفة جداً');
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
            message: '.لقد قمت بإنشاء حساب مسبقاً، الرجاء تسجيل الدخول');
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: 'تأكد من إتصالك بالإنترنت');
      } else {
        throw CustomException(
            message: '.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى');
      }
    } catch (e) {
      log('Exception in FirebaseAuthService.createUserWithEmailAndPassword : ${e.toString}');
      throw CustomException(
          message: '.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى');
    }
  }

  Future<User> signinWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log('Exception in FirebaseAuthService.signinWithEmailAndPassword : ${e.toString} and code is ${e.code}');
      if (e.code == 'user-not-found') {
        throw CustomException(
            message: 'البريد الإلكتروني أو كلمة المرور غير صحيحة');
      } else if (e.code == 'wrong-password') {
        throw CustomException(
            message: 'البريد الإلكتروني أو كلمة المرور غير صحيحة');
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: 'تأكد من إتصالك بالإنترنت');
      } else {
        throw CustomException(
            message: '.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى');
      }
    } catch (e) {
      log('Exception in FirebaseAuthService.signinWithEmailAndPassword : ${e.toString}');
      throw CustomException(
          message: '.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى');
    }
  }

  // Future<User> signinWithGoogle() async {
  //   try {
  //     final GoogleSignIn googleSignIn = GoogleSignIn.instance;
  //     googleSignIn.initialize();
  //     final GoogleSignInAccount googleUser = await googleSignIn.authenticate();
  //     final GoogleSignInAuthentication googleAuth = googleUser.authentication;
  //     final credential = GoogleAuthProvider.credential(
  //       idToken: googleAuth.idToken,
  //     );
  //     return (await FirebaseAuth.instance.signInWithCredential(credential))
  //         .user!;
  //   } catch (e) {
  //     log('Exception in FirebaseAuthService.signinWithGoogle : ${e.toString}');
  //     throw CustomException(
  //         message: '.لقد حدث خطأ ما، الرجاء المحاولة مره أخرى');
  //   }
  // }

  Future<User> signinWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    return (await FirebaseAuth.instance.signInWithCredential(credential)).user!;
  }

  bool isSignedIn() {
    return FirebaseAuth.instance.currentUser != null;
  }

  // Future<User> signinWithFacebook() async {
  //   final LoginResult loginResult = await FacebookAuth.instance.login();
  //   final OAuthCredential facebookAuthCredential =
  //       FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);
  //   return (await FirebaseAuth.instance
  //           .signInWithCredential(facebookAuthCredential))
  //       .user!;
  // }

  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser!.delete();
  }
}
