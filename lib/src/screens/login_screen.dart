import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';
import 'register_screen.dart';
import '../i18n/strings.dart';
import '../state/auth_controller.dart';
import '../widgets/infographic_frame.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_field_x.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool loading = false;
  String? error;

  @override
  void dispose() { email.dispose(); pass.dispose(); super.dispose(); }

  Future<void> submit() async {
    setState(() { loading = true; error = null; });
    final err = await context.read<AuthController>().login(email: email.text.trim(), password: pass.text);
    if (!mounted) return;
    setState(() => loading = false);
    if (err != null) { setState(() => error = err); return; }
    Navigator.popUntil(context, (r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('login'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: InfographicFrame(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset('assets/images/logo1.png',
                  height: 140, width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 140, decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(16)),
                    child: const Center(child: Icon(Icons.image, color: Color(0xFF1976D2))),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextFieldX(controller: email, label: s.t('email'), keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 12),
              TextFieldX(controller: pass, label: s.t('password'), obscure: true),
              const SizedBox(height: 8),
              if (error != null) Align(alignment: Alignment.centerLeft, child: Text(error!, style: const TextStyle(color: Colors.red))),
              const Spacer(),
              PrimaryButton(text: loading ? "..." : s.t('login'), color: const Color(0xFF0D47A1), onPressed: loading ? null : submit),
            ],
          ),
        ),
      ),
    );
  }
}
