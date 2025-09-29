import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/user_session.dart';
import '../../widgets/buttons.dart';
import '../../widgets/fields.dart';
import '../../widgets/misc.dart';
import '../../widgets/gaps.dart';
import '../dashboard/dashboard_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  void dispose() { email.dispose(); pass.dispose(); super.dispose(); }

  Future<void> _login() async {
    final ok = await UserSession.instance.login(email: email.text.trim(), password: pass.text);
    if (!mounted) return;
    if (ok) {
      // Check if there's a pending action (like package selection)
      // For now, redirect to dashboard
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const DashboardPage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email / password salah')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => Navigator.of(context).pop()),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('LOGIN', textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800)),
                  gap(6),
                  Text('Enter your email and password to login', textAlign: TextAlign.center, style: GoogleFonts.poppins(color: const Color(0xFF8892A0))),
                  gap(26),

                  RoundField(c: email, hint: 'Enter Email Address'),
                  gap(12),
                  RoundField(c: pass, hint: 'Enter Your Password', ob: true),
                  gap(10),

                  Align(alignment: Alignment.centerRight,
                    child: TextButton(onPressed: () {}, style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      child: Text('Forgot Password?', style: GoogleFonts.poppins(color: const Color(0xFF20BFA2), fontWeight: FontWeight.w600, fontSize: 12.5)),
                    ),
                  ),
                  gap(8),

                  ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF63D1BE), foregroundColor: Colors.white,
                      elevation: 2, padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                    child: Text('Login', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
                  ),

                  gap(20),
                  const DividerWithText(text: 'or'),
                  gap(14),

                  GoogleButton(label: 'Login with Google', onTap: _login),

                  const Spacer(),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("Don't have an account? ", style: GoogleFonts.poppins(color: const Color(0xFF8B8B8B))),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterPage())),
                      child: Text('Sign Up', style: GoogleFonts.poppins(color: const Color(0xFF20BFA2), fontWeight: FontWeight.w600)),
                    ),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
