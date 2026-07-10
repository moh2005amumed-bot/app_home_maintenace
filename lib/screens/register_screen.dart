// screens/register_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String role = 'customer';
  bool obscure = true;

  final name = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  final techAddress = TextEditingController();

  // خدمات الفني (Checkboxes)
  final Map<String, bool> techServices = {
    'كهرباء': true,
    'سباكة': false,
    'تكييف': false,
    'دهان': false,
  };

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    pass.dispose();
    techAddress.dispose();
    super.dispose();
  }

  void _register() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم إنشاء الحساب (واجهة فقط)')),
    );
    Navigator.pop(context);
  }

  Widget _chip(bool active, String text, VoidCallback onTap) {
    final bg = active ? AppTheme.wood : AppTheme.text.withOpacity(.06);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.text.withOpacity(.12)),
        ),
        child: Center(child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.text))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedServices = techServices.entries.where((e) => e.value).map((e) => e.key).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء حساب')),
        body: AppTheme.background(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: AppTheme.glassCard(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'إنشاء حساب جديد',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.text),
                        ),
                        const SizedBox(height: 14),

                        Row(
                          children: [
                            Expanded(child: _chip(role == 'technician', 'فني', () => setState(() => role = 'technician'))),
                            const SizedBox(width: 12),
                            Expanded(child: _chip(role == 'customer', 'عميل', () => setState(() => role = 'customer'))),
                          ],
                        ),
                        const SizedBox(height: 14),

                        if (role == 'technician') ...[
                          TextField(
                            controller: techAddress,
                            decoration: const InputDecoration(
                              hintText: 'عنوان الفني (المنطقة/الشارع)',
                              prefixIcon: Icon(Icons.location_on_outlined),
                            ),
                          ),
                          const SizedBox(height: 12),

                          Text(
                            'الخدمات التي تقدمها:',
                            style: TextStyle(color: AppTheme.gold.withOpacity(.95), fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 6),

                          ...techServices.keys.map((k) {
                            return CheckboxListTile(
                              value: techServices[k],
                              onChanged: (v) => setState(() => techServices[k] = v ?? false),
                              title: Text(k, style: const TextStyle(color: AppTheme.text, fontWeight: FontWeight.w800)),
                              activeColor: AppTheme.gold,
                              checkColor: const Color(0xFF2B1F1A),
                              controlAffinity: ListTileControlAffinity.leading,
                            );
                          }),

                          if (selectedServices.isEmpty)
                            Text('اختر خدمة واحدة على الأقل', style: TextStyle(color: AppTheme.text.withOpacity(.75))),
                          const SizedBox(height: 8),
                        ],

                        TextField(
                          controller: name,
                          decoration: const InputDecoration(hintText: 'الاسم الكامل', prefixIcon: Icon(Icons.badge_outlined)),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: phone,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(hintText: 'رقم الجوال', prefixIcon: Icon(Icons.phone_in_talk_outlined)),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(hintText: 'البريد الإلكتروني', prefixIcon: Icon(Icons.mail_outline)),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: pass,
                          obscureText: obscure,
                          decoration: InputDecoration(
                            hintText: 'كلمة المرور',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() => obscure = !obscure),
                              icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(height: 54, child: ElevatedButton(onPressed: _register, child: const Text('إنشاء حساب'))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}