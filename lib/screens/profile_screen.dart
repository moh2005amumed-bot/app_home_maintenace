// screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/session_store.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final displayName = SessionStore.role == 'technician' ? SessionStore.technicianName : SessionStore.customerName;
    final address = SessionStore.role == 'technician' ? SessionStore.technicianAddress : SessionStore.customerAddress;
    final role = SessionStore.role == 'technician' ? 'فني' : 'عميل';

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('حسابي')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: AppTheme.glassCard(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.text.withOpacity(.06),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.text.withOpacity(.12)),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: AppTheme.text),
                    title: Text(displayName, style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.text)),
                    subtitle: Text('الدور: $role\nالعنوان: $address', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton(
                    onPressed: () async {
                      final c = TextEditingController(text: address);
                      final saved = await showDialog<bool>(
                        context: context,
                        builder: (_) {
                          return AlertDialog(
                            backgroundColor: AppTheme.glass,
                            title: const Text('تغيير العنوان', style: TextStyle(color: AppTheme.text)),
                            content: TextField(
                              controller: c,
                              decoration: const InputDecoration(hintText: 'اكتب العنوان الجديد'),
                            ),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('إلغاء')),
                              ElevatedButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('حفظ'),
                              ),
                            ],
                          );
                        },
                      );

                      if (saved == true) {
                        final newAddr = c.text.trim();
                        if (SessionStore.role == 'technician') {
                          SessionStore.technicianAddress = newAddr;
                        } else {
                          SessionStore.customerAddress = newAddr;
                        }
                        // إعادة بناء بسيطة
                        (context as Element).markNeedsBuild();
                      }
                    },
                    child: const Text('تغيير العنوان'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(height: 54, width: double.infinity, child: ElevatedButton(onPressed: () => _logout(context), child: const Text('تسجيل الخروج'))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}