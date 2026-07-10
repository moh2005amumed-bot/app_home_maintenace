// data/technicians_store.dart
class Technician {
  final String id;
  final String name;
  final String city;
  final double rating;
  final String address;
  final List<String> skills;
  final List<String> services;

  Technician({
    required this.id,
    required this.name,
    required this.city,
    required this.rating,
    required this.address,
    required this.skills,
    required this.services,
  });
}

class TechniciansStore {
  static final technicians = <Technician>[
    Technician(
      id: 't1',
      name: 'محمد',
      city: 'صنعاء',
      rating: 4.7,
      address: 'صنعاء - سعوان ',
      skills: ['تمديدات كهربائية', 'لوحات توزيع', 'إضاءة', 'تشخيص أعطال'],
      services: ['كهرباء'],
    ),
    Technician(
      id: 't2',
      name: 'أحمد',
      city: 'صنعاء',
      rating: 4.5,
      address: 'صنعاء - التحرير',
      skills: ['كشف تسريب', 'تركيب خلاطات', 'صيانة مواسير', 'سخانات'],
      services: ['سباكة'],
    ),
    Technician(
      id: 't3',
      name: 'علي',
      city: 'صنعاء',
      rating: 4.3,
      address: 'صنعاء - شارع هايل',
      skills: ['شحن فريون', 'تنظيف فلاتر', 'صيانة وحدات', 'تشخيص أعطال'],
      services: ['تكييف'],
    ),
    Technician(
      id: 't4',
      name: 'سعيد',
      city: 'صنعاء',
      rating: 4.6,
      address: 'صنعاء - الجراف',
      skills: ['دهان داخلي', 'دهان خارجي', 'معالجة رطوبة', 'تشطيب'],
      services: ['دهان'],
    ),
    Technician(
      id: 't5',
      name: 'خالد',
      city: 'صنعاء',
      rating: 4.4,
      address: 'صنعاء - المطار ',
      skills: ['صيانة أعطال', 'خبرة عامة', 'إضاءة', 'كشف تسريب'],
      services: ['كهرباء', 'سباكة'],
    ),
  ];

  static List<Technician> byService(String serviceName) =>
      technicians.where((t) => t.services.contains(serviceName)).toList();

  static Technician? byId(String id) {
    for (final t in technicians) {
      if (t.id == id) return t;
    }
    return null;
  }
}