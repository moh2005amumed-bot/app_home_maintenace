// screens/edit_address_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/session_store.dart';
import '../data/technicians_store.dart';

class EditAddressScreen extends StatefulWidget {
  const EditAddressScreen({super.key});

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  late final TextEditingController address;

  @override
  void initState() {
    super.initState();
    address = TextEditingController(
      text: SessionStore.role == 'technician'
          ? SessionStore.technicianAddress
          : SessionStore.customerAddress,
    );
  }

  @override
  void dispose() {
    address.dispose();
    super.dispose();
  }

  void _save() {
    final newAddr = address.text.trim();
    if (newAddr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل العنوان')),
      );
      return;
    }

    if (SessionStore.role == 'technician') {
      // تحديث عنوان الفني في الجلسة
      SessionStore.technicianAddress = newAddr;

      // وتحديثه في قائمة الفنيين حتى يظهر للعميل
      final tech = TechniciansStore.byId(SessionStore.technicianId);
      if (tech != null) {
        // لأن Technician class حقولها final، نعيد بناء العنصر
        TechniciansStore.technicians.removeWhere((t) => t.id == tech.id);
        TechniciansStore.technicians.add(
          Technician(
            id: tech.id,
            name: tech.name,
            city: tech.city,
            rating: tech.rating,
            address: newAddr,
            skills: tech.skills,
            services: tech.services,
          ),
        );
      }
    } else {
      SessionStore.customerAddress = newAddr;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ العنوان')),
    );

    Navigator.pop(context, true); // نرجع true حتى نعمل refresh
  }

  @override
  Widget build(BuildContext context) {
    final title = SessionStore.role == 'technician' ? 'تغيير عنوان الفني' : 'تغيير عنوان العميل';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: AppTheme.background(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: AppTheme.glassCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: address,
                      decoration: const InputDecoration(
                        hintText: 'اكتب العنوان الجديد',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _save,
                        child: const Text('حفظ'),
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