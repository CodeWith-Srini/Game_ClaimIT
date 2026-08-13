import 'package:claimit_app/core/constants/app_constants.dart';
import 'package:claimit_app/core/routes/route_names.dart';
import 'package:claimit_app/core/storage/shared_pref.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashViewModel extends ChangeNotifier {
  bool loading = false;

  void init(context) async {
    // await productApiCall();
    await checkLogin(context);
  }

  checkLogin(context) async {
    var isLogged = await HelperFunction.getIsLoggedIn();

    if (isLogged == false || isLogged == null) {
      Get.offAllNamed(RouteNames.loginpage);
    } else {
      var email = await HelperFunction.getMailSP();
      var password = await HelperFunction.getPasswordSP();
      ConstantValues.usermail = email;

      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email!,
          password: password!,
        );

        Get.offAllNamed(RouteNames.dashboard);
      } on FirebaseAuthException catch (e) {
        String message = 'Login failed';

        if (e.code == 'user-not-found') {
          message = 'No account found with this email';
        } else if (e.code == 'wrong-password') {
          message = 'Wrong password';
        } else if (e.code == 'invalid-email') {
          message = 'Invalid email address';
        } else if (e.code == 'too-many-requests') {
          message = 'Too many attempts. Try again later';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        Get.offAllNamed(RouteNames.loginpage);
      }
    }
  }
}
