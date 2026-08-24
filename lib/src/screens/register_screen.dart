import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.dart';
import '../state/auth_controller.dart';
import '../widgets/infographic_frame.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_field_x.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final pass2 = TextEditingController();
  final name = TextEditingController();

  bool loading = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    pass2.dispose();
    name.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    FocusScope.of(context).unfocus();

    if (name.text.trim().isEmpty) {
      setState(() => error = "Name is required");
      return;
    }
    if (pass.text != pass2.text) {
      setState(() => error = "Passwords do not match");
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    final err = await context.read<AuthController>().register(
      name: name.text.trim(),
      email: email.text.trim(),
      password: pass.text,
    );

    if (!mounted) return;

    setState(() => loading = false);

    if (err != null) {
      setState(() => error = err);
      return;
    }

    Navigator.popUntil(context, (r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final s = StringsScope.of(context);
    final isAr = s.isAr;

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.t('register')),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0D47A1),
                Color(0xFF1976D2),
                Color(0xFF64B5F6),
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      // Header (logo + title)
                      const SizedBox(height: 10),
                      _HeaderCard(isAr: isAr),
                      const SizedBox(height: 14),

                      // Form Card
                      InfographicFrame(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 18,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                isAr ? "إنشاء حساب" : "Create Account",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0D47A1),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                isAr
                                    ? "أدخل بياناتك للبدء في اللعبة التعليمية."
                                    : "Enter your details to start the learning game.",
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: Colors.black.withOpacity(0.65),
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Name
                              TextFieldX(
                                controller: name,
                                label: isAr ? "الاسم" : "Name",
                                keyboardType: TextInputType.name,
                              ),
                              const SizedBox(height: 12),

                              // Email
                              TextFieldX(
                                controller: email,
                                label: s.t('email'),
                                keyboardType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 12),

                              // Password
                              TextFieldX(
                                controller: pass,
                                label: s.t('password'),
                                obscure: true,
                              ),
                              const SizedBox(height: 12),

                              // Confirm password
                              TextFieldX(
                                controller: pass2,
                                label: s.t('confirm_password'),
                                obscure: true,
                              ),

                              if (error != null) ...[
                                const SizedBox(height: 10),
                                _ErrorBanner(text: error!),
                              ],

                              const SizedBox(height: 16),

                              // Register button
                              PrimaryButton(
                                text: loading ? "..." : s.t('register'),
                                color: const Color(0xFF0D47A1),
                                onPressed: loading ? null : submit,
                              ),

                              const SizedBox(height: 10),

                              // Small footer text (optional)
                              Text(
                                isAr
                                    ? "بالضغط على تسجيل سيتم إنشاء حسابك."
                                    : "By registering, your account will be created.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black.withOpacity(0.55),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),
                    ],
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

class _HeaderCard extends StatelessWidget {
  final bool isAr;
  const _HeaderCard({required this.isAr});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 520),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.96),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.auto_graph_rounded,
                color: Color(0xFF0D47A1), size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
              isAr ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(
                  isAr ? "لعبة الإنفوجرافيك التعليمية" : "Infographics Learning Game",
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isAr
                      ? "سجّلي حسابك وابدئي المراحل مع صعوبة تكيفية."
                      : "Register and start stages with adaptive difficulty.",
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.black.withOpacity(0.60),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String text;

  const _ErrorBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE57373)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Color(0xFFD32F2F), size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFFD32F2F), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}