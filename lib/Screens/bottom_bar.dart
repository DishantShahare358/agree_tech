import 'package:agrisist/Screens/support/support_main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'CropsPage.dart';
import 'HomePage.dart';
import 'plan/PlanePage.dart';


class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    CropsPage(),
    PlanPage(),
    SupportPages(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory, // Remove ripple effect
          highlightColor: Colors.transparent,    // Remove highlight effect
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onTabTapped,
          selectedItemColor: Colors.green, // Selected item color
          unselectedItemColor: Colors.grey, // Unselected item color
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.agriculture_outlined), label: "Crops"),
            BottomNavigationBarItem(icon: Icon(Icons.assignment_outlined), label: "Plan"),
            BottomNavigationBarItem(icon: Icon(Icons.support_agent_outlined), label: "Support"),
          ],
        ),
      ),
    );
  }
}
