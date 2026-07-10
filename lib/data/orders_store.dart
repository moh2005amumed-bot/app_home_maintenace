// data/orders_store.dart
class AppOrder {
  final String id;
  final String serviceName;
  final List<String> requiredSkills;
  final String technicianId;
  final String technicianName;
  final String customerName;
  final String location;
  final String description;

  String status; // pending_verification | sent_to_tech | in_progress | done | rejected

  int? rating;
  String? reviewNote;

  AppOrder({
    required this.id,
    required this.serviceName,
    required this.requiredSkills,
    required this.technicianId,
    required this.technicianName,
    required this.customerName,
    required this.location,
    required this.description,
    this.status = 'pending_verification',
    this.rating,
    this.reviewNote,
  });
}

class OrdersStore {
  static final List<AppOrder> orders = [];

  static void add(AppOrder order) => orders.add(order);

  static List<AppOrder> customerOrders(String customerName) =>
      orders.where((o) => o.customerName == customerName).toList();

  static List<AppOrder> technicianOrders(String technicianId) =>
      orders.where((o) =>
          o.technicianId == technicianId &&
          (o.status == 'sent_to_tech' || o.status == 'in_progress' || o.status == 'done'))
      .toList();

  static List<AppOrder> pendingVerification() =>
      orders.where((o) => o.status == 'pending_verification').toList();
}