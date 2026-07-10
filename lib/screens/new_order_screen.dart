// screens/new_order_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/orders_store.dart';
import '../data/technicians_store.dart';
import '../data/session_store.dart';

class NewOrderScreen extends StatefulWidget {
  final String serviceName;
  final String technicianId;
  final List<String> requiredSkills;

  const NewOrderScreen({
    super.key,
    required this.serviceName,
    required this.technicianId,
    required this.requiredSkills,
  });

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  final location = TextEditingController();
  final desc = TextEditingController();

  @override
  void dispose() {
    location.dispose();
    desc.dispose();
    super.dispose();
  }

  void _send() {
    if (location.text.trim().isEmpty || desc.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل الموقع والتفاصيل')),
      );
      return;
    }

    final tech = TechniciansStore.byId(widget.technicianId);
    if (tech == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الفني غير موجود')),
      );
      return;
    }

    OrdersStore.add(
      AppOrder(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        serviceName: widget.serviceName,
        requiredSkills: widget.requiredSkills, // ✅ مهم
        technicianId: tech.id,
        technicianName: tech.name,
        customerName: SessionStore.customerName,
        location: location.text.trim(),
        description: desc.text.trim(),
        status: 'pending_verification',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم إرسال الطلب وبانتظار تحقق المدير')),
    );

    // رجوع لقائمة الفنيين ثم الخدمات
    Navigator.pop(context);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final tech = TechniciansStore.byId(widget.technicianId);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('طلب ${widget.serviceName}')),
        body: AppTheme.background(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: AppTheme.glassCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ListView(
                  children: [
                    Text(
                      'الفني المختار: ${tech?.name ?? "-"}',
                      style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 10),

                    if (widget.requiredSkills.isNotEmpty) ...[
                      Text(
                        'المهارات المطلوبة:',
                        style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.requiredSkills.map((s) {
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
                      const SizedBox(height: 12),
                    ],

                    TextField(
                      controller: location,
                      decoration: const InputDecoration(
                        hintText: 'الموقع / اسم المنشأة',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: desc,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'تفاصيل المشكلة...',
                        prefixIcon: Icon(Icons.description_outlined),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _send,
                        child: const Text('إرسال الطلب'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}