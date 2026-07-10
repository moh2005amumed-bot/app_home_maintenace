// data/service_skills_store.dart
class ServiceSkillsStore {
  static const Map<String, List<String>> skillsByService = {
    'كهرباء': ['تمديدات كهربائية', 'لوحات توزيع', 'إضاءة', 'تشخيص أعطال'],
    'سباكة': ['كشف تسريب', 'تركيب خلاطات', 'صيانة مواسير', 'سخانات'],
    'تكييف': ['شحن فريون', 'تنظيف فلاتر', 'صيانة وحدات', 'تشخيص أعطال'],
    'دهان': ['دهان داخلي', 'دهان خارجي', 'معالجة رطوبة', 'تشطيب'],
  };

  static List<String> skillsFor(String serviceName) =>
      skillsByService[serviceName] ?? const [];
}