import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/primary_button.dart';

class EmployeesPage extends StatefulWidget {
  const EmployeesPage({super.key});

  @override
  State<EmployeesPage> createState() => _EmployeesPageState();
}

class _EmployeesPageState extends State<EmployeesPage> {
  String searchQuery = "";
  bool editMode = false;

  final List<Map<String, dynamic>> _employees = [
    {
      "id": "EMP001",
      "name": "Rahul Sharma",
      "department": "IT",
      "designation": "Developer",
      "shift": "General",
      "shiftIn": "09:00 AM",
      "shiftOut": "06:00 PM",
      "annual": 12,
      "sick": 6,
      "casual": 5,
      "status": "Active",
    },
    {
      "id": "EMP002",
      "name": "Priya Singh",
      "department": "HR",
      "designation": "HR Manager",
      "shift": "Flexible",
      "shiftIn": "10:00 AM",
      "shiftOut": "07:00 PM",
      "annual": 10,
      "sick": 5,
      "casual": 4,
      "status": "Active",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _employees.where((e) {
      return e["name"].toLowerCase().contains(searchQuery.toLowerCase()) ||
          e["id"].toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 700;

              return isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Employee Management",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),

                        PrimaryButton(
                          title: "Add Employee",
                          icon: Icons.add,
                          isFullWidth: true,
                          onPressed: _addEmployee,
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            const Text("Edit Mode"),
                            const SizedBox(width: 10),
                            Switch(
                              value: editMode,
                              onChanged: (val) {
                                setState(() {
                                  editMode = val;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Text(
                          "Employee Management",
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const Spacer(),
                        PrimaryButton(
                          title: "Add Employee",
                          icon: Icons.add,
                          isFullWidth: false,
                          onPressed: _addEmployee,
                        ),
                        const SizedBox(width: 20),
                        Row(
                          children: [
                            const Text("Edit Mode"),
                            const SizedBox(width: 8),
                            Switch(
                              value: editMode,
                              onChanged: (val) {
                                setState(() {
                                  editMode = val;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    );
            },
          ),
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
                          DataColumn(label: Text("ID")),
                          DataColumn(label: Text("Name")),
                          DataColumn(label: Text("Department")),
                          DataColumn(label: Text("Designation")),
                          DataColumn(label: Text("Shift")),
                          DataColumn(label: Text("Shift In")),
                          DataColumn(label: Text("Shift Out")),
                          DataColumn(label: Text("Annual")),
                          DataColumn(label: Text("Sick")),
                          DataColumn(label: Text("Casual")),
                          DataColumn(label: Text("Status")),
                          DataColumn(label: Text("Action")),
                        ],
                        rows: filtered.map((e) {
                          return DataRow(
                            cells: [
                              DataCell(Text(e["id"])),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["name"],
                                        onChanged: (val) {
                                          e["name"] = val;
                                        },
                                      )
                                    : Text(e["name"]),
                              ),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["department"],
                                        onChanged: (val) {
                                          e["department"] = val;
                                        },
                                      )
                                    : Text(e["department"]),
                              ),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["designation"],
                                        onChanged: (val) {
                                          e["designation"] = val;
                                        },
                                      )
                                    : Text(e["designation"]),
                              ),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["shift"],
                                        onChanged: (val) {
                                          e["shift"] = val;
                                        },
                                      )
                                    : Text(e["shift"]),
                              ),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["shiftIn"],
                                        onChanged: (val) {
                                          e["shiftIn"] = val;
                                        },
                                      )
                                    : Text(e["shiftIn"]),
                              ),

                              DataCell(
                                editMode
                                    ? TextFormField(
                                        initialValue: e["shiftOut"],
                                        onChanged: (val) {
                                          e["shiftOut"] = val;
                                        },
                                      )
                                    : Text(e["shiftOut"]),
                              ),

                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 60,
                                        child: TextFormField(
                                          initialValue: e["annual"].toString(),
                                          onChanged: (val) {
                                            e["annual"] =
                                                int.tryParse(val) ?? 0;
                                          },
                                        ),
                                      )
                                    : Text(e["annual"].toString()),
                              ),

                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 60,
                                        child: TextFormField(
                                          initialValue: e["sick"].toString(),
                                          onChanged: (val) {
                                            e["sick"] = int.tryParse(val) ?? 0;
                                          },
                                        ),
                                      )
                                    : Text(e["sick"].toString()),
                              ),

                              DataCell(
                                editMode
                                    ? SizedBox(
                                        width: 60,
                                        child: TextFormField(
                                          initialValue: e["casual"].toString(),
                                          onChanged: (val) {
                                            e["casual"] =
                                                int.tryParse(val) ?? 0;
                                          },
                                        ),
                                      )
                                    : Text(e["casual"].toString()),
                              ),

                              DataCell(
                                editMode
                                    ? DropdownButton<String>(
                                        value: e["status"],
                                        items: const [
                                          DropdownMenuItem(
                                            value: "Active",
                                            child: Text("Active"),
                                          ),
                                          DropdownMenuItem(
                                            value: "Inactive",
                                            child: Text("Inactive"),
                                          ),
                                          DropdownMenuItem(
                                            value: "Probation",
                                            child: Text("Probation"),
                                          ),
                                          DropdownMenuItem(
                                            value: "Terminated",
                                            child: Text("Terminated"),
                                          ),
                                        ],
                                        onChanged: (val) {
                                          setState(() {
                                            e["status"] = val!;
                                          });
                                        },
                                      )
                                    : _statusBadge(e["status"]),
                              ),

                              DataCell(
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _employees.remove(e);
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

  void _addEmployee() {
    final nameController = TextEditingController();
    final deptController = TextEditingController();
    final designationController = TextEditingController();
    final shiftController = TextEditingController();
    final shiftInController = TextEditingController();
    final shiftOutController = TextEditingController();
    final annualController = TextEditingController(text: "12");
    final sickController = TextEditingController(text: "6");
    final casualController = TextEditingController(text: "5");

    String status = "Active";

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Employee"),
          content: SizedBox(
            width: 600,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Full Name"),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: deptController,
                    decoration: const InputDecoration(labelText: "Department"),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: designationController,
                    decoration: const InputDecoration(labelText: "Designation"),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: shiftController,
                    decoration: const InputDecoration(labelText: "Shift Name"),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: shiftInController,
                          decoration: const InputDecoration(
                            labelText: "Shift In",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: shiftOutController,
                          decoration: const InputDecoration(
                            labelText: "Shift Out",
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: annualController,
                          decoration: const InputDecoration(
                            labelText: "Annual Leave",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: sickController,
                          decoration: const InputDecoration(
                            labelText: "Sick Leave",
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: casualController,
                          decoration: const InputDecoration(
                            labelText: "Casual Leave",
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: status,
                    items: const [
                      DropdownMenuItem(value: "Active", child: Text("Active")),
                      DropdownMenuItem(
                        value: "Inactive",
                        child: Text("Inactive"),
                      ),
                      DropdownMenuItem(
                        value: "Probation",
                        child: Text("Probation"),
                      ),
                      DropdownMenuItem(
                        value: "Terminated",
                        child: Text("Terminated"),
                      ),
                    ],
                    onChanged: (val) {
                      status = val!;
                    },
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
            PrimaryButton(
              onPressed: () {
                setState(() {
                  _employees.add({
                    "id": "EMP${_employees.length + 1}".padLeft(6, '0'),
                    "name": nameController.text,
                    "department": deptController.text,
                    "designation": designationController.text,
                    "shift": shiftController.text,
                    "shiftIn": shiftInController.text,
                    "shiftOut": shiftOutController.text,
                    "annual": int.tryParse(annualController.text) ?? 0,
                    "sick": int.tryParse(sickController.text) ?? 0,
                    "casual": int.tryParse(casualController.text) ?? 0,
                    "status": status,
                  });
                });
                Navigator.pop(context);
              },
              isFullWidth: false,
              title: "Add Employee",
            ),
          ],
        );
      },
    );
  }

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case "Active":
        color = Colors.green;
        break;
      case "Inactive":
        color = Colors.orange;
        break;
      case "Probation":
        color = Colors.blue;
        break;
      default:
        color = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(status, style: TextStyle(color: color)),
    );
  }
}
