import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/constants.dart';
import '../../core/widgets/module_header.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  String selectedMonth = "February 2026";
  String searchQuery = "";
  bool editMode = false;

  final List<Map<String, dynamic>> _attendance = [
    {
      "id": "EMP001",
      "name": "Rahul Sharma",
      "date": "01 Feb 2026",
      "in": "09:05 AM",
      "out": "06:10 PM",
      "status": "Present",
    },
    {
      "id": "EMP002",
      "name": "Priya Singh",
      "date": "01 Feb 2026",
      "in": "-",
      "out": "-",
      "status": "Absent",
    },
    {
      "id": "EMP003",
      "name": "Amit Verma",
      "date": "01 Feb 2026",
      "in": "10:00 AM",
      "out": "07:00 PM",
      "status": "Present",
    },
  ];

  @override
  Widget build(BuildContext context) {
    int total = _attendance.length;
    int pending = _attendance.where((e) => e["status"] == "Pending").length;
    int approved = _attendance.where((e) => e["status"] == "Approved").length;
    int rejected = _attendance.where((e) => e["status"] == "Rejected").length;
    int sentBack = _attendance.where((e) => e["status"] == "Sent Back").length;

    final filtered = _attendance.where((e) {
      return e["name"].toLowerCase().contains(searchQuery.toLowerCase()) ||
          e["id"].toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          ModuleHeader(
            title: "Attendance Management",
            buttonTitle: "Add Attendance",
            onAdd: _addAttendance,
            editMode: editMode,
            onEditToggle: (val) {
              setState(() => editMode = val);
            },
            extraWidget: DropdownButton<String>(
              value: selectedMonth,
              items: const [
                DropdownMenuItem(
                  value: "February 2026",
                  child: Text("February 2026"),
                ),
                DropdownMenuItem(
                  value: "March 2026",
                  child: Text("March 2026"),
                ),
              ],
              onChanged: (val) {
                setState(() => selectedMonth = val!);
              },
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              SizedBox(
                width: 250,
                child: buildSummaryCard("Total Records", total, Colors.black),
              ),
              SizedBox(
                width: 250,
                child: buildSummaryCard("Pending", pending, Colors.blue),
              ),
              SizedBox(
                width: 250,
                child: buildSummaryCard("Approved", approved, Colors.green),
              ),
              SizedBox(
                width: 250,
                child: buildSummaryCard("Rejected", rejected, Colors.red),
              ),
              SizedBox(
                width: 250,
                child: buildSummaryCard("Sent Back", sentBack, Colors.orange),
              ),
            ],
          ),

          // Row(
          //   children: [
          //     buildSummaryCard("Total Records", total, Colors.black),
          //     const SizedBox(width: 20),
          //     buildSummaryCard("Pending", pending, Colors.blue),
          //     const SizedBox(width: 20),
          //     buildSummaryCard("Approved", approved, Colors.green),
          //     const SizedBox(width: 20),
          //     buildSummaryCard("Rejected", rejected, Colors.red),
          //     const SizedBox(width: 20),
          //     buildSummaryCard("Sent Back", sentBack, Colors.orange),
          //   ],
          // ),
          const SizedBox(height: 20),

          /// SEARCH
          SizedBox(
            width: 350,
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search employee...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) {
                setState(() {
                  searchQuery = val;
                });
              },
            ),
          ),

          const SizedBox(height: 20),

          /// TABLE
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black.withOpacity(0.04),
                  ),
                ],
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: constraints.maxWidth,
                      ),
                      child: DataTable(
                        columnSpacing: 40,
                        headingRowColor: MaterialStateProperty.all(
                          const Color(0xffF3F4F6),
                        ),
                        columns: const [
                          DataColumn(label: Text("Employee ID")),
                          DataColumn(label: Text("Name")),
                          DataColumn(label: Text("Date")),
                          DataColumn(label: Text("Punch In")),
                          DataColumn(label: Text("Punch Out")),
                          DataColumn(label: Text("Status")),
                        ],
                        rows: filtered.map((e) {
                          return DataRow(
                            cells: [
                              /// EMP ID
                              DataCell(Text(e["id"])),

                              /// NAME
                              DataCell(Text(e["name"])),

                              /// DATE
                              DataCell(Text(e["date"])),

                              /// PUNCH IN
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 100,
                                        child: TextFormField(
                                          initialValue: e["in"],
                                          onChanged: (val) {
                                            e["in"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["in"]),
                              ),

                              /// PUNCH OUT
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 100,
                                        child: TextFormField(
                                          initialValue: e["out"],
                                          onChanged: (val) {
                                            e["out"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["out"]),
                              ),

                              /// STATUS
                              DataCell(
                                Row(
                                  children: [
                                    buildStatusChip(e["status"]),
                                    const SizedBox(width: 10),

                                    PopupMenuButton<String>(
                                      onSelected: (value) {
                                        setState(() {
                                          e["status"] = value;
                                        });
                                      },
                                      itemBuilder: (context) => const [
                                        PopupMenuItem(
                                          value: "Approved",
                                          child: Text("Approve"),
                                        ),
                                        PopupMenuItem(
                                          value: "Rejected",
                                          child: Text("Reject"),
                                        ),
                                        PopupMenuItem(
                                          value: "Sent Back",
                                          child: Text("Send Back"),
                                        ),
                                        PopupMenuItem(
                                          value: "Pending",
                                          child: Text("Reset to Pending"),
                                        ),
                                      ],
                                      icon: const Icon(Icons.more_vert),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addAttendance() {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final dateController = TextEditingController();
    final inController = TextEditingController();
    final outController = TextEditingController();
    String status = "Present";

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Attendance"),
          content: SizedBox(
            width: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: "Employee ID"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Employee Name"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: "Date"),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: inController,
                        decoration: const InputDecoration(
                          labelText: "Punch In",
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: outController,
                        decoration: const InputDecoration(
                          labelText: "Punch Out",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: status,
                  items: const [
                    DropdownMenuItem(value: "Present", child: Text("Present")),
                    DropdownMenuItem(value: "Absent", child: Text("Absent")),
                    DropdownMenuItem(value: "Leave", child: Text("Leave")),
                  ],
                  onChanged: (val) => status = val!,
                  decoration: const InputDecoration(labelText: "Status"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _attendance.add({
                    "id": idController.text,
                    "name": nameController.text,
                    "date": dateController.text,
                    "in": inController.text,
                    "out": outController.text,
                    "status": status,
                  });
                });
                Navigator.pop(context);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
