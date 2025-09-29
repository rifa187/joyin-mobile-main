import 'package:flutter/material.dart';

class RoundField extends StatelessWidget {
  final TextEditingController c;
  final String hint;
  final bool ob;
  final TextInputType? type;
  const RoundField({
    super.key,
    required this.c,
    required this.hint,
    this.ob = false,
    this.type,
  });

  @override
  Widget build(BuildContext context) => Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Center(
          child: TextField(
            controller: c,
            obscureText: ob,
            keyboardType: type,
            decoration: InputDecoration(isCollapsed: true, border: InputBorder.none, hintText: hint),
          ),
        ),
      );
}
