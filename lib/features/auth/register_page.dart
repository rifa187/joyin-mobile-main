import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/user_session.dart';
import '../../widgets/buttons.dart';
import '../../widgets/fields.dart';
import '../../widgets/misc.dart';
import '../../widgets/gaps.dart';
import '../dashboard/dashboard_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController(); // hanya UI
  final pass = TextEditingController();
  final pass2 = TextEditingController();
  bool agree = false;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    pass.dispose();
    pass2.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!agree) return;

    final nm = name.text.trim();
    final em = email.text.trim();
    final pw = pass.text;

    if (nm.isEmpty || em.isEmpty || pw.isEmpty || pw != pass2.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi data & pastikan password sama')),
      );
      return;
    }

    // Simpan akun ke storage
    await UserSession.instance.register(name: nm, email: em, password: pw);

    // Auto-login setelah register
    final ok = await UserSession.instance.login(email: em, password: pw);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Terjadi kesalahan login')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(28, 18, 28, 18 + bottomInset),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.chevron_left),
                    ),
                  ),
                  gap(4),
                  Text(
                    'Sign Up',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  gap(4),
                  Text(
                    'Create your account',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(color: const Color(0xFF8892A0)),
                  ),
                  gap(22),
                  RoundField(c: name, hint: 'Enter Your Name'),
                  gap(12),
                  RoundField(c: email, hint: 'Enter Email Address'),
                  gap(12),
                  RoundField(c: phone, hint: 'Enter Phone Number'),
                  gap(12),
                  RoundField(c: pass, hint: 'Enter Password', ob: true),
                  gap(12),
                  RoundField(c: pass2, hint: 'Confirm Password', ob: true),
                  gap(12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: agree,
                        onChanged: (v) => setState(() => agree = v ?? false),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: GoogleFonts.poppins(color: const Color(0xFF8B8B8B)),
                            children: [
                              const TextSpan(text: 'I understand the '),
                              TextSpan(
                                text: 'terms & policy',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF20BFA2),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  gap(6),
                  ElevatedButton(
                    onPressed: agree ? _signUp : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF63D1BE),
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text(
                      'Sign Up',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
                    ),
                  ),
                  gap(18),
                  const DividerWithText(text: 'or'),
                  gap(14),
                  GoogleButton(label: 'Sign Up with Google', onTap: _signUp),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
