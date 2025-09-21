import 'package:flutter/material.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  final List<Map<String, dynamic>> tickets = const [
    {
      "title": "Yellowing leaves on sugarcane",
      "ticketId": "TK001",
      "date": "2024-04-28",
      "status": "In Progress"
    },
    {
      "title": "Irrigation system not working",
      "ticketId": "TK002",
      "date": "2024-04-25",
      "status": "Resolved"
    },
    {
      "title": "Fertilizer dosage query",
      "ticketId": "TK003",
      "date": "2024-04-27",
      "status": "Open"
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Open":
        return Colors.red;
      case "In Progress":
        return Colors.orange;
      case "Resolved":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            title: Text(ticket["title"]),
            subtitle: Text("Ticket #${ticket["ticketId"]}\nSubmitted on ${ticket["date"]}"),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _statusColor(ticket["status"]).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                ticket["status"],
                style: TextStyle(
                  color: _statusColor(ticket["status"]),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
