// screens/order_details_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/orders_store.dart';

class OrderDetailsScreen extends StatefulWidget {
  final AppOrder order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  int stars = 0;
  final note = TextEditingController();

  @override
  void initState() {
    super.initState();
    stars = widget.order.rating ?? 0;
    note.text = widget.order.reviewNote ?? '';
  }

  @override
  void dispose() { note.dispose(); super.dispose(); }

  void _rate() {
    if (widget.order.status != 'done') {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لا يمكن التقييم قبل اكتمال الطلب')));
      return;
    }
    if (stars == 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اختر عدد النجوم')));
      return;
    }
    setState(() {
      widget.order.rating = stars;
      widget.order.reviewNote = note.text.trim();
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إرسال التقييم')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الطلب')),
        body: AppTheme.background(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: AppTheme.glassCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ListView(
                  children: [
                    Text('${o.serviceName} - ${o.location}',
                        style: const TextStyle(color: AppTheme.text, fontSize: 18, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    Text('الفني: ${o.technicianName}', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                    const SizedBox(height: 8),
                    Text('الحالة: ${o.status}', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                    const SizedBox(height: 12),
                    Text('الوصف: ${o.description}', style: TextStyle(color: AppTheme.text.withOpacity(.85))),
                    const SizedBox(height: 18),

                    if (o.status == 'done') ...[
                      const Text('تقييم الفني', style: TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(5, (i) {
                          final v = i + 1;
                          final active = v <= stars;
                          return IconButton(
                            onPressed: () => setState(() => stars = v),
                            icon: Icon(active ? Icons.star : Icons.star_border,
                                color: active ? AppTheme.gold : AppTheme.text.withOpacity(.45)),
                          );
                        }),
                      ),
                      TextField(
                        controller: note,
                        maxLines: 3,
                        decoration: const InputDecoration(hintText: 'ملاحظة (اختياري)', prefixIcon: Icon(Icons.comment_outlined)),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(height: 54, child: ElevatedButton(onPressed: _rate, child: const Text('إرسال التقييم'))),
                    ] else
                      Text('التقييم متاح بعد اكتمال الطلب', style: TextStyle(color: AppTheme.text.withOpacity(.65))),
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