import 'package:staff_task_manager/models/user.dart';

class Session {
  static User? currentUser;
  static String? token; // ready for JWT later — store the token string here

  static bool get isLoggedIn => currentUser != null;

  static void logout() {
    currentUser = null;
    token = null;
  }
}