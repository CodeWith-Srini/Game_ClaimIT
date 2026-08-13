import 'dart:developer';

import 'package:claimit_app/core/routes/route_names.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final supabase = Supabase.instance.client;

  Future<void> login(String email, String password) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
    Get.toNamed(RouteNames.dashboard);
  }

  Future<bool> insertUser(
    String? username,
    String? email,
    String? password,
  ) async {
    try {
      final authResponse = await supabase.auth.signUp(
        email: email,
        password: password!,
      );

      final user = authResponse.user;

      if (user == null) return false;

      await supabase.from('UserMaster').insert({
        'id': user.id,
        'username': username,
        'email': email,
      });

      return true;
    } catch (e) {
      log('Sign Up Error :$e');
      return false;
    }
  }
}
