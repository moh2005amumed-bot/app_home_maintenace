// screens/technician_shell_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'technician_home_screen.dart';
import 'technician_tasks_screen.dart';
import 'profile_screen.dart';

class TechnicianShellScreen extends StatefulWidget {
  const TechnicianShellScreen({super.key});

  @override
  State<TechnicianShellScreen> createState() => _TechnicianShellScreenState();
}

class _TechnicianShellScreenState extends State<TechnicianShellScreen> {
  int index = 0;

  final pages = const [
    TechnicianHomeScreen(),
    TechnicianTasksScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: AppTheme.background(child: pages[index]),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (i) => setState(() => index = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'لوحة الفني'),
            BottomNavigationBarItem(icon: Icon(Icons.task_alt), label: 'الطلبات'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}