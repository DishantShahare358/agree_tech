import 'package:flutter/material.dart';

class WeeklyPage extends StatelessWidget {
  const WeeklyPage({super.key});

  Widget buildTask(String title, String day, String priority, Color color, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(day),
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
        buildTask("Apply organic fertilizer", "Monday", "high", Colors.red, Icons.grass),
        buildTask("Spray neem oil for pest control", "Wednesday", "medium", Colors.green, Icons.sanitizer),
        buildTask("Soil pH testing", "Friday", "low", Colors.brown, Icons.science),
        buildTask("Equipment maintenance", "Sunday", "medium", Colors.green, Icons.build),
      ],
    );
  }
}
