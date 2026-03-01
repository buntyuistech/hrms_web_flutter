import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/constants.dart';
import '../../core/widgets/module_header.dart';

class LeavePage extends StatefulWidget {
  const LeavePage({super.key});

  @override
  State<LeavePage> createState() => _LeavePageState();
}

class _LeavePageState extends State<LeavePage> {
  String searchQuery = "";
  bool editMode = false;

  final List<Map<String, dynamic>> _leaveData = [
    {
      "id": "EMP001",
      "name": "Rahul Sharma",
      "type": "Annual",
      "from": "10 Feb 2026",
      "to": "12 Feb 2026",
      "days": 2,
      "status": "Approved",
    },
    {
      "id": "EMP002",
      "name": "Priya Singh",
      "type": "Sick",
      "from": "15 Feb 2026",
      "to": "15 Feb 2026",
      "days": 1,
      "status": "Pending",
    },
  ];

  @override
  Widget build(BuildContext context) {
    int total = _leaveData.length;
    int pending = _leaveData.where((e) => e["status"] == "Pending").length;
    int approved = _leaveData.where((e) => e["status"] == "Approved").length;
    int rejected = _leaveData.where((e) => e["status"] == "Rejected").length;
    int sentBack = _leaveData.where((e) => e["status"] == "Sent Back").length;

    final filtered = _leaveData.where((e) {
      return e["name"].toLowerCase().contains(searchQuery.toLowerCase()) ||
          e["id"].toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          ModuleHeader(
            title: "Leave Management",
            buttonTitle: "Add Leave",
            onAdd: _addLeave,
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
                          DataColumn(label: Text("Type")),
                          DataColumn(label: Text("From")),
                          DataColumn(label: Text("To")),
                          DataColumn(label: Text("Days")),
                          DataColumn(label: Text("Status")),
                          DataColumn(label: Text("Action")),
                        ],
                        rows: filtered.map((e) {
                          return DataRow(
                            cells: [
                              DataCell(Text(e["id"])),
                              DataCell(Text(e["name"])),

                              /// TYPE
                              DataCell(
                                editMode
                                    ? DropdownButton<String>(
                                        value: e["type"],
                                        items: const [
                                          DropdownMenuItem(
                                            value: "Annual",
                                            child: Text("Annual"),
                                          ),
                                          DropdownMenuItem(
                                            value: "Sick",
                                            child: Text("Sick"),
                                          ),
                                          DropdownMenuItem(
                                            value: "Casual",
                                            child: Text("Casual"),
                                          ),
                                        ],
                                        onChanged: (val) {
                                          setState(() {
                                            e["type"] = val!;
                                          });
                                        },
                                      )
                                    : Text(e["type"]),
                              ),

                              /// FROM
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 120,
                                        child: TextFormField(
                                          initialValue: e["from"],
                                          onChanged: (val) {
                                            e["from"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["from"]),
                              ),

                              /// TO
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 120,
                                        child: TextFormField(
                                          initialValue: e["to"],
                                          onChanged: (val) {
                                            e["to"] = val;
                                          },
                                        ),
                                      )
                                    : Text(e["to"]),
                              ),

                              /// DAYS
                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 60,
                                        child: TextFormField(
                                          initialValue: e["days"].toString(),
                                          onChanged: (val) {
                                            e["days"] = int.tryParse(val) ?? 1;
                                          },
                                        ),
                                      )
                                    : Text(e["days"].toString()),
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

                              /// ACTION
                              DataCell(
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _leaveData.remove(e);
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

  void _addLeave() {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final fromController = TextEditingController();
    final toController = TextEditingController();
    final daysController = TextEditingController();

    String type = "Annual";
    String status = "Pending";

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Leave"),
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
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: type,
                  items: const [
                    DropdownMenuItem(value: "Annual", child: Text("Annual")),
                    DropdownMenuItem(value: "Sick", child: Text("Sick")),
                    DropdownMenuItem(value: "Casual", child: Text("Casual")),
                  ],
                  onChanged: (val) => type = val!,
                  decoration: const InputDecoration(labelText: "Leave Type"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: fromController,
                  decoration: const InputDecoration(labelText: "From Date"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: toController,
                  decoration: const InputDecoration(labelText: "To Date"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: daysController,
                  decoration: const InputDecoration(labelText: "Total Days"),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: status,
                  items: const [
                    DropdownMenuItem(
                      value: "Approved",
                      child: Text("Approved"),
                    ),
                    DropdownMenuItem(
                      value: "Rejected",
                      child: Text("Rejected"),
                    ),
                    DropdownMenuItem(value: "Pending", child: Text("Pending")),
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
                  _leaveData.add({
                    "id": idController.text,
                    "name": nameController.text,
                    "type": type,
                    "from": fromController.text,
                    "to": toController.text,
                    "days": int.tryParse(daysController.text) ?? 1,
                    "status": status,
                  });
                });
                Navigator.pop(context);
              },
              child: const Text("Add Leave"),
            ),
          ],
        );
      },
    );
  }
}
