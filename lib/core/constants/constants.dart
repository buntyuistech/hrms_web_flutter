import 'package:flutter/material.dart';

Widget buildStatusChip(String status) {
  Color color;

  switch (status) {
    case "Approved":
      color = Colors.green;
      break;
    case "Rejected":
      color = Colors.red;
      break;
    case "Sent Back":
      color = Colors.orange;
      break;
    case "Pending":
      color = Colors.blue;
      break;
    default:
      color = Colors.grey;
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: TextStyle(color: color, fontWeight: FontWeight.w600),
    ),
  );
}

Widget buildSummaryCard(String title, int count, Color color) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.04)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 10),
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    ),
  );
}
