import 'package:flutter/material.dart';
import 'package:flutter_supa_splash/presentations/screens/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  static const String routename = "HomeScreen";

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = false;

  Future<void> _handleLogout() async {
    setState(() {
      isLoading = true;
    });

    await Supabase.instance.client.auth.signOut();

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, LoginScreen.routename);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Color(0xFF7c5cff),
        iconTheme: IconThemeData(color: Colors.white), // íconos (back, menu)
        actionsIconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: _handleLogout, icon: Icon(Icons.logout)),
        ], // íconos de acciones
      ),
      body: Stack(
        children: [
          // Contenido principal de la página
          Center(
            child: Text(
              'Bienvenido a la Home',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          // Spinner centrado mientras isLoading sea true
          if (isLoading)
            Container(
              color: Colors.black54, // Fondo semitransparente
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
