import 'package:flutter/material.dart';

class MonthlyPage extends StatelessWidget {
  const MonthlyPage({super.key});

  Widget buildTask(String title, String week, String priority, Color color, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(week),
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
        buildTask("Deep soil analysis", "Week 1", "high", Colors.red, Icons.analytics),
        buildTask("Major fertilizer application (NPK)", "Week 2", "high", Colors.red, Icons.science),
        buildTask("Pest control assessment", "Week 3", "medium", Colors.green, Icons.bug_report),
        buildTask("Crop progress review", "Week 4", "medium", Colors.green, Icons.calendar_today),
      ],
    );
  }
}
