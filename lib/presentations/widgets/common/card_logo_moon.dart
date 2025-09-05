import 'package:flutter/material.dart';

class CardLogoMoon extends StatelessWidget {
  const CardLogoMoon({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      color: Color(0XFF1a1f24),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Image.asset('assets/moon.png', width: 40, height: 40),
      ),
    );
  }
}
