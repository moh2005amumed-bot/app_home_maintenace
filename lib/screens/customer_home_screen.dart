// screens/customer_home_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'tech_list_screen.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = const ['كهرباء', 'سباكة', 'تكييف', 'دهان'];

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('الخدمات')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, i) {
            final s = services[i];
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TechListScreen(serviceName: s))),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.text.withOpacity(.06),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.text.withOpacity(.12)),
                ),
                child: Center(child: Text(s, style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900))),
              ),
            );
          },
        ),
      ),
    );
  }
}