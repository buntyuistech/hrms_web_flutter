import 'role.dart';

class Permission {
  static bool canManageEmployees(UserRole role) {
    return role == UserRole.superAdmin || role == UserRole.hr;
  }

  static bool canApproveRequests(UserRole role) {
    return role == UserRole.superAdmin || role == UserRole.hr;
  }

  static bool canProcessPayroll(UserRole role) {
    return role == UserRole.superAdmin || role == UserRole.hr;
  }

  static bool canViewAllAttendance(UserRole role) {
    return role == UserRole.superAdmin ||
        role == UserRole.hr ||
        role == UserRole.manager;
  }

  static bool canAddHoliday(UserRole role) {
    return role == UserRole.superAdmin || role == UserRole.hr;
  }
}
