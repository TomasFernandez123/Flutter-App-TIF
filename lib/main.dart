import 'package:flutter/material.dart';
import 'package:flutter_supa_splash/presentations/screens/home.dart';
import 'package:flutter_supa_splash/presentations/screens/login_screen.dart';
import 'package:flutter_supa_splash/presentations/screens/register_screen.dart';
import 'package:flutter_supa_splash/presentations/screens/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  String supabaseURL = dotenv.env['SUPABASE_URL'] ?? '';
  String supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  await Supabase.initialize(url: supabaseURL, anonKey: supabaseAnonKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material APP',
      theme: ThemeData(scaffoldBackgroundColor: Color(0XFF0b0f14)),
      home: AnimatedSplashScreenWidget(),
      routes: {
        LoginScreen.routename: (context) => const LoginScreen(),
        RegisterScreen.routename: (context) => const RegisterScreen(),
        HomePage.routename: (context) => const HomePage(),
      },
    );
  }
}
