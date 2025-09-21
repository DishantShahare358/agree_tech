
import 'package:agrisist/Screens/support/ticket_page.dart';
import 'package:flutter/material.dart';

import 'get_help.dart';

class SupportPages extends StatelessWidget {
  const SupportPages({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back),
          title: const Text("Support Center"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Get Help"),
              Tab(text: "My Tickets"),
              Tab(text: "FAQ"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            GetHelpPage(),
            MyTicketsPage(),
            Center(child: Text("FAQ Section Coming Soon...")),
          ],
        ),
      ),
    );
  }
}
