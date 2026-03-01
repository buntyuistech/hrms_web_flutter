import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/module_header.dart';

class HolidayPage extends StatefulWidget {
  const HolidayPage({super.key});

  @override
  State<HolidayPage> createState() => _HolidayPageState();
}

class _HolidayPageState extends State<HolidayPage> {
  bool editMode = false;
  bool calendarView = false;

  final List<Map<String, dynamic>> _holidays = [
    {
      "name": "Republic Day",
      "date": "26 Jan 2026",
      "type": "National",
      "active": true,
    },
    {"name": "Holi", "date": "14 Mar 2026", "type": "Optional", "active": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          ModuleHeader(
            title: "Holiday Management",
            buttonTitle: "Add Holiday",
            onAdd: _addHoliday,
            editMode: editMode,
            onEditToggle: (val) {
              setState(() => editMode = val);
            },
            extraWidget: IconButton(
              icon: Icon(
                calendarView ? Icons.table_chart : Icons.calendar_month,
              ),
              onPressed: () {
                setState(() => calendarView = !calendarView);
              },
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: calendarView ? _buildCalendarView() : _buildTableView(),
          ),
        ],
      ),
    );
  }

  /// ===================== TABLE VIEW =====================

  Widget _buildTableView() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.04)),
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
                  DataColumn(label: Text("Holiday Name")),
                  DataColumn(label: Text("Date")),
                  DataColumn(label: Text("Type")),
                  DataColumn(label: Text("Active")),
                  DataColumn(label: Text("Action")),
                ],
                rows: _holidays.map((e) {
                  return DataRow(
                    cells: [
                      /// NAME
                      DataCell(
                        editMode
                            ? SizedBox(
                                width: 180,
                                child: TextFormField(
                                  initialValue: e["name"],
                                  onChanged: (val) {
                                    e["name"] = val;
                                  },
                                ),
                              )
                            : Text(e["name"]),
                      ),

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

                      /// TYPE
                      DataCell(
                        editMode
                            ? DropdownButton<String>(
                                value: e["type"],
                                items: const [
                                  DropdownMenuItem(
                                    value: "National",
                                    child: Text("National"),
                                  ),
                                  DropdownMenuItem(
                                    value: "Optional",
                                    child: Text("Optional"),
                                  ),
                                  DropdownMenuItem(
                                    value: "Company",
                                    child: Text("Company"),
                                  ),
                                ],
                                onChanged: (val) {
                                  setState(() {
                                    e["type"] = val!;
                                  });
                                },
                              )
                            : _typeBadge(e["type"]),
                      ),

                      /// ACTIVE
                      DataCell(
                        editMode
                            ? Switch(
                                value: e["active"],
                                onChanged: (val) {
                                  setState(() {
                                    e["active"] = val;
                                  });
                                },
                              )
                            : Text(e["active"] ? "Active" : "Inactive"),
                      ),

                      /// DELETE
                      DataCell(
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _holidays.remove(e);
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
    );
  }

  /// ===================== CALENDAR VIEW =====================

  Widget _buildCalendarView() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GridView.builder(
        itemCount: _holidays.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          childAspectRatio: 2.5,
        ),
        itemBuilder: (context, index) {
          final holiday = _holidays[index];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: holiday["active"]
                  ? const Color(0xffEFF6FF)
                  : const Color(0xffF3F4F6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  holiday["name"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(holiday["date"]),
                const SizedBox(height: 8),
                Text("Type: ${holiday["type"]}"),
              ],
            ),
          );
        },
      ),
    );
  }

  void _addHoliday() {
    final nameController = TextEditingController();
    final dateController = TextEditingController();
    String type = "National";
    bool active = true;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add Holiday"),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Holiday Name",
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: dateController,
                    decoration: const InputDecoration(
                      labelText: "Holiday Date",
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: type,
                    items: const [
                      DropdownMenuItem(
                        value: "National",
                        child: Text("National"),
                      ),
                      DropdownMenuItem(
                        value: "Optional",
                        child: Text("Optional"),
                      ),
                      DropdownMenuItem(
                        value: "Company",
                        child: Text("Company"),
                      ),
                    ],
                    onChanged: (val) => type = val!,
                    decoration: const InputDecoration(
                      labelText: "Holiday Type",
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    value: active,
                    onChanged: (val) => active = val,
                    title: const Text("Active"),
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
                  _holidays.add({
                    "name": nameController.text,
                    "date": dateController.text,
                    "type": type,
                    "active": active,
                  });
                });
                Navigator.pop(context);
              },
              child: const Text("Add Holiday"),
            ),
          ],
        );
      },
    );
  }

  Widget _typeBadge(String type) {
    Color color;

    switch (type) {
      case "National":
        color = Colors.blue;
        break;
      case "Optional":
        color = Colors.orange;
        break;
      default:
        color = Colors.green;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(type, style: TextStyle(color: color)),
    );
  }
}
