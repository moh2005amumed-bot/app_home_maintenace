// screens/technicians_list_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/technicians_store.dart';
import '../data/service_skills_store.dart';
import 'new_order_screen.dart';

class TechListScreen extends StatefulWidget {
  final String serviceName;
  const TechListScreen({super.key, required this.serviceName});

  @override
  State<TechListScreen> createState() => _TechListScreenState();
}

class _TechListScreenState extends State<TechListScreen> {
  String query = '';
  final Set<String> selectedSkills = {};

  @override
  Widget build(BuildContext context) {
    final allSkills = ServiceSkillsStore.skillsFor(widget.serviceName);

    // الفنيين الذين يقدمون الخدمة
    final base = TechniciansStore.byService(widget.serviceName);

    // فلترة بالمهارات المختارة: الفني لازم يحتوي كل المهارات المختارة
    final filteredBySkills = selectedSkills.isEmpty
        ? base
        : base.where((t) => selectedSkills.every((s) => t.skills.contains(s))).toList();

    // فلترة بالبحث
    final techs = filteredBySkills.where((t) {
      final q = query.trim();
      if (q.isEmpty) return true;
      return t.name.contains(q) ||
          t.city.contains(q) ||
          t.address.contains(q) ||
          t.skills.any((s) => s.contains(q));
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('فنيين: ${widget.serviceName}')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  hintText: 'بحث (اسم/مدينة/مهارة)...',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) => setState(() => query = v),
              ),
              const SizedBox(height: 12),

              // ✅ فلاتر المهارات الخاصة بالخدمة
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'حدد المهارة المطلوبة:',
                  style: TextStyle(
                    color: AppTheme.gold.withOpacity(.95),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              if (allSkills.isEmpty)
                Text('لا توجد مهارات معرفة لهذه الخدمة', style: TextStyle(color: AppTheme.text.withOpacity(.75)))
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: allSkills.map((s) {
                      final active = selectedSkills.contains(s);
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () {
                            setState(() {
                              if (active) {
                                selectedSkills.remove(s);
                              } else {
                                selectedSkills.add(s);
                              }
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: active ? AppTheme.wood : AppTheme.text.withOpacity(.06),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: AppTheme.text.withOpacity(.12)),
                            ),
                            child: Text(
                              s,
                              style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

              const SizedBox(height: 12),
              Divider(color: AppTheme.text.withOpacity(.12)),
              const SizedBox(height: 12),

              Expanded(
                child: techs.isEmpty
                    ? Center(
                        child: Text(
                          'لا يوجد فني مطابق للمهارات المختارة',
                          style: TextStyle(color: AppTheme.text.withOpacity(.75)),
                        ),
                      )
                    : ListView.separated(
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
                                          Text('العنوان: ${t.address}', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 40,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => NewOrderScreen(
                                                serviceName: widget.serviceName,
                                                technicianId: t.id,
                                                requiredSkills: selectedSkills.toList(), // ✅ نرسل المهارات المطلوبة للطلب
                                              ),
                                            ),
                                          );
                                        },
                                        child: const Text('اختيار'),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text('المهارات المتوفرة:',
                                    style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900)),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: t.skills.map((s) {
                                    final highlighted = selectedSkills.contains(s);
                                    return Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: highlighted ? AppTheme.wood : AppTheme.text.withOpacity(.06),
                                        borderRadius: BorderRadius.circular(999),
                                        border: Border.all(color: AppTheme.text.withOpacity(.12)),
                                      ),
                                      child: Text(
                                        s,
                                        style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w700),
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
            ],
          ),
        ),
      ),
    );
  }
}