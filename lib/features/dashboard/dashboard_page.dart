import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../core/widgets/primary_button.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width < 1100;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ================= KPI SECTION =================
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                _kpiCard("Total Employees", "128", Icons.people, Colors.blue),
                _kpiCard("Active Employees", "118", Icons.badge, Colors.green),
                _kpiCard(
                  "On Probation",
                  "6",
                  Icons.hourglass_empty,
                  Colors.orange,
                ),
                _kpiCard(
                  "Present Today",
                  "110",
                  Icons.check_circle,
                  Colors.teal,
                ),
                _kpiCard("Absent Today", "8", Icons.cancel, Colors.red),
                _kpiCard(
                  "Pending Leave",
                  "12",
                  Icons.event_busy,
                  Colors.purple,
                ),
                _kpiCard(
                  "Missing Punch",
                  "5",
                  Icons.punch_clock,
                  Colors.deepOrange,
                ),
                _kpiCard(
                  "Upcoming Holidays",
                  "3",
                  Icons.calendar_month,
                  Colors.indigo,
                ),
              ],
            ),

            const SizedBox(height: 40),

            /// ================= CHART SECTION =================
            isTablet
                ? Column(
                    children: const [
                      AttendanceChart(),
                      SizedBox(height: 30),
                      LeaveChart(),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(child: AttendanceChart()),
                      SizedBox(width: 30),
                      Expanded(child: LeaveChart()),
                    ],
                  ),

            const SizedBox(height: 40),

            /// ================= ALERTS + HOLIDAYS =================
            isTablet
                ? Column(
                    children: const [
                      AlertsCard(),
                      SizedBox(height: 20),
                      HolidayCard(),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(child: AlertsCard()),
                      SizedBox(width: 30),
                      Expanded(child: HolidayCard()),
                    ],
                  ),

            const SizedBox(height: 40),

            /// ================= QUICK ACTIONS =================
            const QuickActions(),
          ],
        ),
      ),
    );
  }

  /// KPI CARD
  static Widget _kpiCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.04)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AttendanceChart extends StatelessWidget {
  const AttendanceChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Attendance Overview",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    value: 110,
                    color: Colors.green,
                    title: "Present",
                  ),
                  PieChartSectionData(
                    value: 8,
                    color: Colors.red,
                    title: "Absent",
                  ),
                  PieChartSectionData(
                    value: 10,
                    color: Colors.orange,
                    title: "Leave",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LeaveChart extends StatelessWidget {
  const LeaveChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Leave Trend",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [BarChartRodData(toY: 4, color: Colors.blue)],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [BarChartRodData(toY: 6, color: Colors.blue)],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [BarChartRodData(toY: 3, color: Colors.blue)],
                  ),
                  BarChartGroupData(
                    x: 3,
                    barRods: [BarChartRodData(toY: 8, color: Colors.blue)],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AlertsCard extends StatelessWidget {
  const AlertsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("HR Alerts", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 15),
          ListTile(
            leading: Icon(Icons.warning, color: Colors.orange),
            title: Text("12 Leave requests pending approval"),
          ),
          ListTile(
            leading: Icon(Icons.punch_clock, color: Colors.red),
            title: Text("5 Missing punch requests"),
          ),
          ListTile(
            leading: Icon(Icons.person_add, color: Colors.blue),
            title: Text("3 New employees joined this week"),
          ),
        ],
      ),
    );
  }
}

class HolidayCard extends StatelessWidget {
  const HolidayCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Upcoming Holidays",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          ListTile(title: Text("Holi"), subtitle: Text("14 Mar 2026")),
          ListTile(
            title: Text("Independence Day"),
            subtitle: Text("15 Aug 2026"),
          ),
        ],
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      children: [
        PrimaryButton(
          title: "Add Employee",
          icon: Icons.person_add,
          isFullWidth: false,
          onPressed: () {},
        ),
        PrimaryButton(
          title: "Approve Leave",
          icon: Icons.approval,
          isFullWidth: false,
          onPressed: () {},
        ),
        PrimaryButton(
          title: "Mark Attendance",
          icon: Icons.edit_calendar,
          isFullWidth: false,
          onPressed: () {},
        ),
      ],
    );
  }
}
