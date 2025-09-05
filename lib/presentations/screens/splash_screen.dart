import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_supa_splash/presentations/screens/home.dart';
import 'package:flutter_supa_splash/presentations/screens/login_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AnimatedSplashScreenWidget extends StatelessWidget {
  const AnimatedSplashScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    return AnimatedSplashScreen(
      splash: Column(
        spacing: 20,
        children: [
          const Text(
            'Tomas Fernandez',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          Lottie.asset('assets/animation.json'),

          const Text(
            'División 121',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
      backgroundColor: Color(0XFF0b0f14),
      splashIconSize: 300,
      duration: 4500,
      nextScreen: supabase.auth.currentSession != null
          ? const HomePage()
          : const LoginScreen(),
    );
  }
}
