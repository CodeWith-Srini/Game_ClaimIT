import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final supabase = Supabase.instance.client;

  Future<void> login(String email, String password) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  // Future<bool> insertUser({required GiveawayModel game}) async {
  //   await supabase.from('UserMaster').insert({
  //     'username': username,
  //     'email': email,
  //     'profile_image': profile_image,
  //   });

  //   return true;
  // }
}
