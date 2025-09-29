import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class LandingDrawer extends StatelessWidget {
  final double width;
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  const LandingDrawer({
    super.key,
    required this.width,
    required this.selected,
    required this.onSelect,
    required this.onLogin,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    const items = ['Beranda', 'Paket', 'Tutorial', 'Tentang Kami'];

    Widget card(String t, bool sel, VoidCallback onTap) => AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: sel ? AppColors.joyin : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: sel ? null : Border.all(color: AppColors.sidebarBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(sel ? .06 : .04),
                blurRadius: sel ? 8 : 6,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Text(
                  t,
                  style: GoogleFonts.poppins(
                      fontSize: 13.5, fontWeight: FontWeight.w700, color: sel ? Colors.white : const Color(0xFF3F3F46)),
                ),
              ),
            ),
          ),
        );

    Widget authBtn(String t, VoidCallback onTap) => SizedBox(
          height: 44,
          child: OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.sidebarBorder, width: 1.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(t, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          ),
        );

    return Material(
      elevation: 10,
      child: Container(
        width: width,
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: 8),
          Center(child: Image.asset('assets/images/logo_joyin.png', width: 96)),
          const SizedBox(height: 22),
          for (int i = 0; i < items.length; i++) ...[
            card(items[i], selected == i, () => onSelect(i)),
            const SizedBox(height: 14),
          ],
          const Spacer(),
          authBtn('Login', onLogin),
          const SizedBox(height: 10),
          authBtn('Register', onRegister),
        ]),
      ),
    );
  }
}
