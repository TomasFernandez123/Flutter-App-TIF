import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_supa_splash/presentations/screens/home.dart';
import 'package:flutter_supa_splash/presentations/screens/register_screen.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/auth_button.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/auth_text_field.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/password_form_field.dart';
import 'package:flutter_supa_splash/presentations/widgets/common/card_logo_moon.dart';
import 'package:flutter_supa_splash/services/auth_service.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class LoginScreen extends StatefulWidget {
  static const String routename = "RegisterScreen";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormBuilderState> _formkey = GlobalKey<FormBuilderState>();
  bool isLoading = false;

  final List<Map<String, String>> quickUsers = [
    {'email': 'user1@example.com', 'password': '123456'},
    {'email': 'user2@example.com', 'password': '123456'},
    {'email': 'user3@example.com', 'password': '123456'},
  ];

  Future<void> _handleLogin() async {
    if (!(_formkey.currentState?.saveAndValidate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor corrige los errores del formulario'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var form = _formkey.currentState?.value;
    final String email = form?['email'];
    final String password = form?['password'];

    final result = await AuthService.signIn(
      email: email,
      password: password.trim(),
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (result.success) {
      Navigator.pushReplacementNamed(context, HomePage.routename);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.message ?? 'Error en el login'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Center(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Color(0xFF20262b)),
                ),
                color: Color(0XFF0f1418),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: FormBuilder(
                    key: _formkey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CardLogoMoon(),
                        Text(
                          'Bienvenido',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Inicia sesion para continuar explorando',
                          style: const TextStyle(color: Color(0xFF6b7280)),
                        ),

                        AuthTextField(
                          name: 'email',
                          label: 'Ingrese su correo electronico',
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'El correo es requerido',
                            ),
                            FormBuilderValidators.email(
                              errorText: 'Email invalido',
                            ),
                          ]),
                        ),

                        PasswordFormField(
                          name: 'password',
                          labelText: 'Contraseña',
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'La contraseña es requerida',
                            ),
                            FormBuilderValidators.minLength(
                              6,
                              errorText:
                                  'La contraseña debe tener al menos 6 caracteres',
                            ),
                          ]),
                        ),

                        SizedBox(height: size.height * 0.02),

                        AuthButton(
                          isLoading: isLoading,
                          text: 'Iniciar sesión',
                          onPressed: _handleLogin,
                        ),

                        SizedBox(height: 20),

                        Text(
                          'Acceso rápido:',
                          style: TextStyle(color: Colors.grey[400]),
                        ),

                        SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: quickUsers.asMap().entries.map((entry) {
                            int idx = entry.key;
                            Map<String, String> user = entry.value;

                            return ElevatedButton(
                              onPressed: () {
                                // Llenar el formulario automáticamente
                                _formkey.currentState?.fields['email']
                                    ?.didChange(user['email']);
                                _formkey.currentState?.fields['password']
                                    ?.didChange(user['password']);

                                // Llamar a tu método de login
                                _handleLogin();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF7c5cff),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 10,
                                ),
                              ),
                              child: Text(
                                'User ${idx + 1}',
                                style: TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),

                        SizedBox(height: size.height * 0.01),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              RegisterScreen.routename,
                            );
                          },
                          child: const Text(
                            '¿No tienes una cuenta? Registrate aqui',
                            style: TextStyle(
                              color: Colors.deepPurple,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
