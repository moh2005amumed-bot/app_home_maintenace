// screens/customer_shell_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'customer_home_screen.dart';
import 'customer_orders_screen.dart';
import 'profile_screen.dart';

class CustomerShellScreen extends StatefulWidget {
  const CustomerShellScreen({super.key});
  @override
  State<CustomerShellScreen> createState() => _CustomerShellScreenState();
}

class _CustomerShellScreenState extends State<CustomerShellScreen> {
  int index = 0;
  final pages = const [CustomerHomeScreen(), CustomerOrdersScreen(), ProfileScreen()];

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
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'الخدمات'),
            BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'طلباتي'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}