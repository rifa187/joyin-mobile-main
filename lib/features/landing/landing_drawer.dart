import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class LandingDrawer extends StatelessWidget {
  final double width;
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogin;
  final VoidCallback? onRegister;
  const LandingDrawer({
    super.key,
    required this.width,
    required this.selected,
    required this.onSelect,
    required this.onLogin,
    this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    const items = ['Beranda', 'Paket', 'Tutorial', 'Tentang Kami'];

    Widget navTile(String label, bool active, VoidCallback onTap) {
      final radius = BorderRadius.circular(16);
      return AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: active ? AppColors.joyin : Colors.transparent,
          borderRadius: radius,
          border: active ? null : Border.all(color: AppColors.sidebarBorder, width: 1.3),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: AppColors.joyin.withOpacity(.28),
                    offset: const Offset(0, 12),
                    blurRadius: 24,
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : const Color(0xFF3F3F46),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Material(
      elevation: 10,
      child: Container(
        width: width,
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(18, 24, 18, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Image.asset('assets/images/logo_joyin.png', width: 92),
            ),
            const SizedBox(height: 30),
            for (var i = 0; i < items.length; i++) ...[
              navTile(items[i], selected == i, () => onSelect(i)),
              const SizedBox(height: 14),
            ],
            const Spacer(),
            SizedBox(
              height: 46,
              child: ElevatedButton(
                onPressed: onLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.btnPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Login',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            if (onRegister != null) ...[
              const SizedBox(height: 12),
              TextButton(
                onPressed: onRegister,
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF3F3F46),
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
                child: const Text('Register'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
