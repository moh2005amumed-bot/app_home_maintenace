// screens/admin_verify_orders_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/orders_store.dart';

class AdminVerifyOrdersScreen extends StatefulWidget {
  const AdminVerifyOrdersScreen({super.key});

  @override
  State<AdminVerifyOrdersScreen> createState() => _AdminVerifyOrdersScreenState();
}

class _AdminVerifyOrdersScreenState extends State<AdminVerifyOrdersScreen> {
  void _sendToTech(AppOrder o) {
    setState(() => o.status = 'sent_to_tech');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم التحقق وإرسال الطلب للفني')),
    );
  }

  void _reject(AppOrder o) {
    setState(() => o.status = 'rejected');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم رفض الطلب (بلاغ كاذب)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pending = OrdersStore.pendingVerification();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('لوحة المدير - تحقق الطلبات')),
        body: AppTheme.background(
          child: pending.isEmpty
              ? Center(
                  child: Text(
                    'لا توجد طلبات بانتظار التحقق',
                    style: TextStyle(color: AppTheme.text.withOpacity(.75)),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: pending.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final o = pending[i];
                    return Container(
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
                            '${o.serviceName} - ${o.location}',
                            style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 6),
                          Text('العميل: ${o.customerName}',
                              style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                          const SizedBox(height: 6),
                          Text('الفني المختار: ${o.technicianName}',
                              style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                          const SizedBox(height: 10),
                          Text('الوصف:',
                              style: TextStyle(
                                color: AppTheme.gold.withOpacity(.95),
                                fontWeight: FontWeight.w900,
                              )),
                          const SizedBox(height: 6),
                          Text(o.description, style: TextStyle(color: AppTheme.text.withOpacity(.85))),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () => _sendToTech(o),
                                  child: const Text('تم التحقق → إرسال للفني'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _reject(o),
                                  child: const Text('رفض'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}