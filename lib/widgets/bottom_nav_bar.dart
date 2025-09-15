import 'package:flutter/material.dart';
import 'package:food/screens/home_screen.dart';
import 'package:food/screens/profile_screen.dart';
import '../screens/history_screen.dart';
import '../screens/plan_screen.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  List<Widget> screens = [
    HomeScreen(),
    PlanScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  List<PersistentBottomNavBarItem> navBarItems = [
    PersistentBottomNavBarItem(
      icon: Icon(Icons.home),
      inactiveIcon: Icon(Icons.home_outlined),
      title: "Home",
    ),
    PersistentBottomNavBarItem(
      icon: Icon(Icons.calendar_month),
      inactiveIcon: Icon(Icons.calendar_month_outlined),
      title: "Plan",
    ),
    PersistentBottomNavBarItem(
      icon: Icon(Icons.history),
      inactiveIcon: Icon(Icons.history_outlined),
      title: "History",
    ),
    PersistentBottomNavBarItem(
      icon: Icon(Icons.person),
      inactiveIcon: Icon(Icons.person_outline),
      title: "Profile",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PersistentTabView(
        context,
        screens: screens,
        items: navBarItems,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        navBarStyle: NavBarStyle.style9,
      ),
    );
  }
}
