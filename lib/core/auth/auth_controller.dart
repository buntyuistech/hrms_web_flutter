import 'role.dart';

class AuthController {
  static UserRole currentRole = UserRole.hr;

  static void switchRole(UserRole role) {
    currentRole = role;
  }
}
