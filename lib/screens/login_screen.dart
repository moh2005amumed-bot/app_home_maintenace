// screens/login_screen.dart
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../data/session_store.dart';
import '../data/technicians_store.dart';

import 'register_screen.dart';
import 'forgot_password_screen.dart';
import 'admin_verify_orders_screen.dart';
import 'customer_shell_screen.dart';
import 'technician_shell_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool usePhone = true;
  String role = 'customer'; // customer / technician
  bool obscure = true;
  String selectedTechId = 't1';

  final phone = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  void dispose() {
    phone.dispose();
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  void _login() {
    SessionStore.role = role;

    if (role == 'technician') {
      final tech = TechniciansStore.byId(selectedTechId);
      SessionStore.technicianId = tech?.id ?? 't1';
      SessionStore.technicianName = tech?.name ?? 'محمد';
      SessionStore.technicianAddress = tech?.address ?? '—';

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TechnicianShellScreen()),
      );
    } else {
      SessionStore.customerName = 'عميل تجريبي';
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CustomerShellScreen()),
      );
    }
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
        child: Center(
          child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900, color: AppTheme.text)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
                        const _Logo(),
                        const SizedBox(height: 14),
                        const Text(
                          'مرحباً بك',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppTheme.text, fontSize: 24, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'سجّل دخولك للوصول إلى حسابك',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppTheme.text.withOpacity(.75)),
                        ),
                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Expanded(child: _chip(usePhone, 'برقم الجوال', () => setState(() => usePhone = true))),
                            const SizedBox(width: 12),
                            Expanded(child: _chip(!usePhone, 'بالبريد', () => setState(() => usePhone = false))),
                          ],
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(child: _chip(role == 'technician', 'فني', () => setState(() => role = 'technician'))),
                            const SizedBox(width: 12),
                            Expanded(child: _chip(role == 'customer', 'عميل', () => setState(() => role = 'customer'))),
                          ],
                        ),

                        if (role == 'technician') ...[
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            value: selectedTechId,
                            dropdownColor: AppTheme.glass,
                            decoration: const InputDecoration(
                              hintText: 'اختر اسم الفني',
                              prefixIcon: Icon(Icons.handyman),
                            ),
                            items: TechniciansStore.technicians
                                .map((t) => DropdownMenuItem(value: t.id, child: Text(t.name)))
                                .toList(),
                            onChanged: (v) => setState(() => selectedTechId = v ?? 't1'),
                          ),
                        ],

                        const SizedBox(height: 14),

                        if (usePhone)
                          TextField(
                            controller: phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              hintText: 'رقم الجوال',
                              prefixIcon: Icon(Icons.phone_in_talk_outlined),
                            ),
                          )
                        else
                          TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              hintText: 'البريد الإلكتروني',
                              prefixIcon: Icon(Icons.mail_outline),
                            ),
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

                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                            child: const Text('نسيت كلمة المرور؟', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w900)),
                          ),
                        ),

                        const SizedBox(height: 6),
                        SizedBox(height: 54, child: ElevatedButton(onPressed: _login, child: const Text('تسجيل دخول'))),

                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminVerifyOrdersScreen())),
                          child: const Text('دخول المدير (تحقق الطلبات)', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w900)),
                        ),

                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('ليس لديك حساب؟ ', style: TextStyle(color: AppTheme.text.withOpacity(.7))),
                            TextButton(
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                              child: const Text('إنشاء حساب جديد', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w900)),
                            ),
                          ],
                        ),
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

class _Logo extends StatelessWidget {
  const _Logo();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 74,
        height: 74,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [AppTheme.gold, Color(0xFF8C6A42)],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: const Icon(Icons.apartment, color: Color(0xFF2B1F1A), size: 34),
      ),
    );
  }
}