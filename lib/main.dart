import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/user_session.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/auth/login_page.dart';
import 'features/landing/joyin.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserSession.instance.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF63D1BE)),
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Joyin',
      theme: base.copyWith(textTheme: GoogleFonts.poppinsTextTheme(base.textTheme)),
      initialRoute: '/onboarding',
      routes: {
        '/': (context) => const JoyinPage(),
        '/login': (context) => const LoginPage(),
        '/onboarding': (context) => const OnboardingPage(),
      },
      // Fallback route in case direct navigation is used
      onGenerateRoute: (settings) {
        if (settings.name == '/login') {
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }
        if (settings.name == '/onboarding') {
          return MaterialPageRoute(builder: (context) => const OnboardingPage());
        }
        return MaterialPageRoute(builder: (context) => const JoyinPage());
      },
    );
  }
}


