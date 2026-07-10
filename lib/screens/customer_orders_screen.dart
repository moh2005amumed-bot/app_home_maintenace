// screens/customer_orders_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/orders_store.dart';
import '../data/session_store.dart';
import 'order_details_screen.dart';

class CustomerOrdersScreen extends StatelessWidget {
  const CustomerOrdersScreen({super.key});

  String _label(String s) {
    switch (s) {
      case 'pending_verification': return 'بانتظار تحقق المدير';
      case 'sent_to_tech': return 'تم إرسال الطلب للفني';
      case 'in_progress': return 'قيد التنفيذ';
      case 'done': return 'مكتمل';
      case 'rejected': return 'مرفوض';
      default: return s;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orders = OrdersStore.customerOrders(SessionStore.customerName);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('طلباتي')),
      body: orders.isEmpty
          ? Center(child: Text('لا يوجد طلبات بعد', style: TextStyle(color: AppTheme.text.withOpacity(.75))))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final o = orders[i];
                return Container(
                  decoration: BoxDecoration(
                    color: AppTheme.text.withOpacity(.06),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.text.withOpacity(.12)),
                  ),
                  child: ListTile(
                    title: Text(o.serviceName, style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.text)),
                    subtitle: Text('الفني: ${o.technicianName} | الحالة: ${_label(o.status)}',
                        style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.text),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => OrderDetailsScreen(order: o))),
                  ),
                );
              },
            ),
    );
  }
}