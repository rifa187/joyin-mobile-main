import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/user_session.dart';
import 'features/landing/landing_page.dart';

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
      home: const LandingPage(),
    );
  }
}
