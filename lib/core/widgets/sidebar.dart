import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../auth/auth_controller.dart';
import '../auth/permissions.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    return Container(
      color: const Color(0xff111827),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            "Urmila HRMS",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),

          _navItem(context, Icons.dashboard, "Dashboard", "/", location),

          if (Permission.canManageEmployees(AuthController.currentRole))
            _navItem(
              context,
              Icons.people,
              "Employees",
              "/employees",
              location,
            ),

          if (Permission.canViewAllAttendance(AuthController.currentRole))
            _navItem(
              context,
              Icons.access_time,
              "Attendance",
              "/attendance",
              location,
            ),

          _navItem(context, Icons.event_note, "Leave", "/leave", location),

          _navItem(
            context,
            Icons.punch_clock,
            "Missing Punch",
            "/missing-punch",
            location,
          ),

          if (Permission.canAddHoliday(AuthController.currentRole))
            _navItem(
              context,
              Icons.calendar_month,
              "Holidays",
              "/holidays",
              location,
            ),
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    IconData icon,
    String title,
    String route,
    String location,
  ) {
    final isActive = location == route;

    return ListTile(
      tileColor: isActive
          ? const Color(0xFF1976D2).withOpacity(0.15)
          : Colors.transparent,
      leading: Icon(
        icon,
        color: isActive ? const Color(0xFF1976D2) : Colors.white70,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isActive ? const Color(0xFF1976D2) : Colors.white70,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      onTap: () => context.go(route),
    );
  }
}
