// screens/technician_home_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/session_store.dart';
import '../data/orders_store.dart';

class TechnicianHomeScreen extends StatelessWidget {
  const TechnicianHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final techId = SessionStore.technicianId;
    final tasks = OrdersStore.technicianOrders(techId);

    // ملاحظة: الطلبات الجديدة للفني هي sent_to_tech
    final newCount = tasks.where((o) => o.status == 'sent_to_tech').length;
    final inProgressCount = tasks.where((o) => o.status == 'in_progress').length;
    final doneCount = tasks.where((o) => o.status == 'done').length;

    Widget statCard(String title, int value) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.text.withOpacity(.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.text.withOpacity(.12)),
          ),
          child: Column(
            children: [
              Text(
                '$value',
                style: const TextStyle(color: AppTheme.text, fontSize: 22, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 6),
              Text(title, style: TextStyle(color: AppTheme.text.withOpacity(.75))),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('لوحة الفني')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.text.withOpacity(.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.text.withOpacity(.12)),
              ),
              child: Text(
                'مرحباً ${SessionStore.technicianName}\nهذه إحصائيات طلباتك:',
                style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                statCard('جديدة', newCount),
                const SizedBox(width: 10),
                statCard('قيد التنفيذ', inProgressCount),
                const SizedBox(width: 10),
                statCard('مكتملة', doneCount),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'ملاحظة: الطلب لا يظهر لك إلا بعد موافقة المدير.',
              style: TextStyle(color: AppTheme.text.withOpacity(.65)),
            ),
          ],
        ),
      ),
    );
  }
}