import 'package:go_router/go_router.dart';

import '../../core/layout/admin_layout.dart';
import '../../features/attendance/attendance_page.dart';
import '../../features/auth/login_page.dart';
import '../../features/dashboard/dashboard_page.dart';
import '../../features/employees/employee_detail_page.dart';
import '../../features/employees/employees_page.dart';
import '../../features/holiday/holiday_page.dart';
import '../../features/leave/leave_page.dart';
import '../../features/missing_punch/missing_punch_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),

      ShellRoute(
        builder: (context, state, child) {
          return AdminLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const DashboardPage(),
          ),
          GoRoute(
            path: '/employees',
            builder: (context, state) => const EmployeesPage(),
          ),
          GoRoute(
            path: '/employees/:id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return EmployeeDetailPage(employeeId: id);
            },
          ),
          GoRoute(
            path: '/attendance',
            builder: (context, state) => const AttendancePage(),
          ),
          GoRoute(
            path: '/leave',
            builder: (context, state) => const LeavePage(),
          ),
          GoRoute(
            path: '/missing-punch',
            builder: (context, state) => const MissingPunchPage(),
          ),
          GoRoute(
            path: '/holidays',
            builder: (context, state) => const HolidayPage(),
          ),
        ],
      ),
    ],
  );
}
