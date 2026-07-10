// screens/tech_list.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/technicians_store.dart';
import 'new_order_screen.dart';

class TechListScreen extends StatelessWidget {
  final String serviceName;
  const TechListScreen({super.key, required this.serviceName});

  @override
  Widget build(BuildContext context) {
    final techs = TechniciansStore.byService(serviceName);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('فنيين خدمة: $serviceName')),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: techs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            final t = techs[i];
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
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppTheme.wood,
                        child: Icon(Icons.handyman, color: AppTheme.text),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name, style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w900)),
                            const SizedBox(height: 2),
                            Text('المدينة: ${t.city} • التقييم: ${t.rating}',
                                style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                            const SizedBox(height: 2),
                            Text('العنوان: ${t.address}',
                                style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NewOrderScreen(
                                serviceName: serviceName,
                                technicianId: t.id,
                                requiredSkills: const [], // ✅ مهم
                              ),
                            ),
                          ),
                          child: const Text('اختيار'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('المهارات:',
                      style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: t.skills.map((s) {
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
            );
          },
        ),
      ),
    );
  }
}