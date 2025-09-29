import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/user_session.dart';
import '../../widgets/gaps.dart';
import 'edit_profile_page.dart';

class DashDrawer extends StatelessWidget {
  final double width;
  final int selectedIndex;
  final VoidCallback onClose;
  final Future<void> Function(int index)? onMenuTap;
  final Future<void> Function()? onLogout;

  const DashDrawer({
    super.key,
    required this.width,
    required this.selectedIndex,
    required this.onClose,
    this.onMenuTap,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SizedBox(
        width: width,
        child: SafeArea(
          child: Column(
            children: [
              // Header logo
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                child: Image.asset('assets/images/logo_joyin.png', height: 54),
              ),
              // Kartu profil ringkas
              const _ProfileCard(),
              gap(10),

              // Menu
              _MenuItem(
                icon: Icons.home_outlined,
                label: 'Beranda',
                active: selectedIndex == 0,
                onTap: () async {
                  await onMenuTap?.call(0);
                },
              ),
              _MenuItem(
                icon: Icons.receipt_long_rounded,
                label: 'Laporan',
                active: selectedIndex == 1,
                onTap: () async {
                  await onMenuTap?.call(1);
                },
              ),
              _MenuItem(
                icon: Icons.inventory_2_outlined,
                label: 'Paket Saya',
                active: selectedIndex == 2,
                onTap: () async {
                  await onMenuTap?.call(2);
                },
              ),
              _MenuItem(
                icon: Icons.settings_suggest_outlined,
                label: 'Pengaturan Bot',
                active: selectedIndex == 3,
                onTap: () async {
                  await onMenuTap?.call(3);
                },
              ),
              _MenuItem(
                icon: Icons.settings_outlined,
                label: 'Pengaturan',
                active: selectedIndex == 4,
                onTap: () async {
                  await onMenuTap?.call(4);
                },
              ),

              const Spacer(),

              // Tombol logout
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B6B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () async {
                      await onLogout?.call();
                    },
                    icon: const Icon(Icons.logout_rounded, size: 18),
                    label: Text('Logout',
                        style: GoogleFonts.poppins(
                            fontSize: 14, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  void _openEdit(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => const EditProfilePage(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFBFEFE5)),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: .05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFEFF4F7),
            child: Icon(Icons.person, size: 20, color: Color(0xFF6B7280)),
          ),
          gap(8),
          ValueListenableBuilder<String?>(
            valueListenable: UserSession.instance.displayName,
            builder: (_, name, __) => Column(
              children: [
                Text(
                  name?.trim().isEmpty ?? true ? 'Enter Your Name' : name!,
                  style: GoogleFonts.poppins(
                      fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                Text(
                  UserSession.instance.current?.email ?? 'Enter Email Address',
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: const Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          gap(8),
          SizedBox(
            height: 28,
            child: OutlinedButton(
              onPressed: () => _openEdit(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF089981),
                side: const BorderSide(color: Color(0xFF089981)),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Edit Profil',
                  style: GoogleFonts.poppins(
                      fontSize: 11.5, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final Future<void> Function()? onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = active ? const Color(0xFF63D1BE) : Colors.white;
    final fg = active ? Colors.white : const Color(0xFF0F172A);
    final border = active ? Colors.transparent : const Color(0xFFE6EEF0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: fg),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                      color: fg, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


