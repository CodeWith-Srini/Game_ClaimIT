import 'dart:developer';

import 'package:claimit_app/core/routes/route_names.dart';
import 'package:claimit_app/core/storage/shared_pref.dart';
import 'package:claimit_app/features/auth/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repository;

  AuthViewModel(this.repository);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final userregistercontroller = TextEditingController();
  final mailregistercontroller = TextEditingController();
  final passwordregistercontroller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  bool isLoading = false;
  bool obscurePassword = true;
  bool isLoadingReg = false;
  bool obscurePasswordReg = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    mailregistercontroller.dispose();
    passwordregistercontroller.dispose();
    super.dispose();
  }

  Future<void> login(String email, String password) async {
    if (!formKey.currentState!.validate()) return;

    isLoading = true;
    notifyListeners();

    try {
      await repository.login(email, password);
    } on AuthException catch (e) {
      log(e.message);
      // rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registerUser() async {
    if (!formKey2.currentState!.validate()) return;

    isLoading = true;
    notifyListeners();

    await repository.insertUser(
      userregistercontroller.text.trim(),
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    await HelperFunction.clearMailSP();
    await HelperFunction.clearPasswordSP();
    await HelperFunction.clearIsLoggedInSP();
    notifyListeners();
    Get.offAllNamed(RouteNames.loginpage);
  }
}
