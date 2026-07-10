// screens/technician_tasks_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/orders_store.dart';
import '../data/session_store.dart';
import '../data/technicians_store.dart';

class TechnicianTasksScreen extends StatefulWidget {
  const TechnicianTasksScreen({super.key});

  @override
  State<TechnicianTasksScreen> createState() => _TechnicianTasksScreenState();
}

class _TechnicianTasksScreenState extends State<TechnicianTasksScreen> {
  void _setStatus(AppOrder o, String s) {
    setState(() => o.status = s);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم تغيير الحالة إلى: $s')),
    );
  }

  String _label(String s) {
    switch (s) {
      case 'sent_to_tech':
        return 'جديد (بعد موافقة المدير)';
      case 'in_progress':
        return 'قيد التنفيذ';
      case 'done':
        return 'مكتمل';
      default:
        return s;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tech = TechniciansStore.byId(SessionStore.technicianId);
    final tasks = OrdersStore.technicianOrders(SessionStore.technicianId);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('طلبات الفني')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (tech != null) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.text.withOpacity(.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.text.withOpacity(.12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مهاراتك:',
                    style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: tech.skills.map((s) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppTheme.text.withOpacity(.06),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppTheme.text.withOpacity(.12)),
                        ),
                        child: Text(
                          s,
                          style: TextStyle(color: AppTheme.text.withOpacity(.9), fontWeight: FontWeight.w700),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],

          if (tasks.isEmpty)
            Center(
              child: Text('لا يوجد طلبات لك الآن', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
            )
          else
            ...tasks.map((t) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.text.withOpacity(.06),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.text.withOpacity(.12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${t.serviceName} - ${t.location}',
                      style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.text),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'العميل: ${t.customerName} • الحالة: ${_label(t.status)}',
                      style: TextStyle(color: AppTheme.text.withOpacity(.75)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'وصف المشكلة:',
                      style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 6),
                    Text(t.description, style: TextStyle(color: AppTheme.text.withOpacity(.85))),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _setStatus(t, 'in_progress'),
                            child: const Text('قيد التنفيذ'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _setStatus(t, 'done'),
                            child: const Text('مكتمل'),
                          ),
                        ),
                      ],
                    ),

                    if (t.status == 'done' && t.rating != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        'تقييم العميل: ${t.rating} نجوم',
                        style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900),
                      ),
                      if ((t.reviewNote ?? '').isNotEmpty)
                        Text('ملاحظة: ${t.reviewNote}', style: TextStyle(color: AppTheme.text.withOpacity(.8))),
                    ],
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}