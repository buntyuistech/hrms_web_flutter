import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/constants.dart';
import '../../core/widgets/module_header.dart';

class MissingPunchPage extends StatefulWidget {
  const MissingPunchPage({super.key});

  @override
  State<MissingPunchPage> createState() => _MissingPunchPageState();
}

class _MissingPunchPageState extends State<MissingPunchPage> {
  String searchQuery = "";
  bool editMode = false;

  final List<Map<String, dynamic>> _punchData = [
    {
      "id": "EMP001",
      "name": "Rahul Sharma",
      "date": "12 Feb 2026",
      "in": "09:30 AM",
      "out": "06:05 PM",
      "reason": "Forgot to punch",
      "status": "Pending",
    },
    {
      "id": "EMP002",
      "name": "Priya Singh",
      "date": "15 Feb 2026",
      "in": "10:00 AM",
      "out": "07:00 PM",
      "reason": "System issue",
      "status": "Approved",
    },
  ];

  @override
  Widget build(BuildContext context) {
    int total = _punchData.length;
    int pending = _punchData.where((e) => e["status"] == "Pending").length;
    int approved = _punchData.where((e) => e["status"] == "Approved").length;
    int rejected = _punchData.where((e) => e["status"] == "Rejected").length;
    int sentBack = _punchData.where((e) => e["status"] == "Sent Back").length;

    final filtered = _punchData.where((e) {
      return e["name"].toLowerCase().contains(searchQuery.toLowerCase()) ||
          e["id"].toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          ModuleHeader(
            title: "Missing Punch Management",
            buttonTitle: "Add Record",
            onAdd: _addPunch,
            editMode: editMode,
            onEditToggle: (val) {
              setState(() => editMode = val);
            },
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
                      constraints: BoxConstraints(minWidth: constraints.maxWidth),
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
                          DataColumn(label: Text("Reason")),
                          DataColumn(label: Text("Status")),
                          DataColumn(label: Text("Action")),
                        ],
                        rows: filtered.map((e) {
                          return DataRow(
                            cells: [
                              DataCell(Text(e["id"])),
                              DataCell(Text(e["name"])),
      
                              /// DATE
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 120,
                                        child: TextFormField(
                                          initialValue: e["date"],
                                          onChanged: (val) {
                                            e["date"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["date"]),
                              ),
      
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
      
                              /// REASON
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 200,
                                        child: TextFormField(
                                          initialValue: e["reason"],
                                          onChanged: (val) {
                                            e["reason"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["reason"]),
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
      
                              /// DELETE
                              DataCell(
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _punchData.remove(e);
                                    });
                                  },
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

  void _addPunch() {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final dateController = TextEditingController();
    final inController = TextEditingController();
    final outController = TextEditingController();
    final reasonController = TextEditingController();

    String status = "Pending";

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Missing Punch Record"),
          content: SizedBox(
            width: 550,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: idController,
                    decoration: const InputDecoration(labelText: "Employee ID"),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Employee Name",
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: dateController,
                    decoration: const InputDecoration(labelText: "Date"),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: inController,
                          decoration: const InputDecoration(
                            labelText: "Punch In Time",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: outController,
                          decoration: const InputDecoration(
                            labelText: "Punch Out Time",
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonController,
                    decoration: const InputDecoration(labelText: "Reason"),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: status,
                    items: const [
                      DropdownMenuItem(
                        value: "Pending",
                        child: Text("Pending"),
                      ),
                      DropdownMenuItem(
                        value: "Approved",
                        child: Text("Approved"),
                      ),
                      DropdownMenuItem(
                        value: "Rejected",
                        child: Text("Rejected"),
                      ),
                    ],
                    onChanged: (val) => status = val!,
                    decoration: const InputDecoration(labelText: "Status"),
                  ),
                ],
              ),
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
                  _punchData.add({
                    "id": idController.text,
                    "name": nameController.text,
                    "date": dateController.text,
                    "in": inController.text,
                    "out": outController.text,
                    "reason": reasonController.text,
                    "status": status,
                  });
                });
                Navigator.pop(context);
              },
              child: const Text("Add Record"),
            ),
          ],
        );
      },
    );
  }
}
