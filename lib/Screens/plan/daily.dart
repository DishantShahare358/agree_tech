import 'package:flutter/material.dart';

class DailyPage extends StatelessWidget {
  const DailyPage({super.key});

  Widget buildTask(String title, String time, String priority, Color color, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(time),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
          child: Text(priority, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        buildTask("Check soil moisture", "6:00 AM", "high", Colors.red, Icons.water_drop),
        buildTask("Monitor crop growth", "8:00 AM", "medium", Colors.green, Icons.eco),
        buildTask("Evening irrigation", "6:00 PM", "high", Colors.red, Icons.opacity),
        buildTask("Check for pests", "7:00 PM", "medium", Colors.green, Icons.bug_report),
      ],
    );
  }
}
