import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_supa_splash/presentations/screens/login_screen.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/auth_button.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/auth_text_field.dart';
import 'package:flutter_supa_splash/presentations/widgets/auth/password_form_field.dart';
import 'package:flutter_supa_splash/presentations/widgets/common/card_logo_moon.dart';
import 'package:flutter_supa_splash/services/auth_service.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterScreen extends StatefulWidget {
  static const String routename = "LoginScreen";

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormBuilderState> _formkey = GlobalKey<FormBuilderState>();
  final SupabaseClient supabase = Supabase.instance.client;
  bool isLoading = false;

  Future<void> _handleRegister() async {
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

    final result = await AuthService.signUp(
      email: email,
      password: password.trim(),
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.message ??
              (result.success ? 'Registro exitoso' : 'Error en el registro'),
        ),
        backgroundColor: result.success ? Colors.green : Colors.red,
      ),
    );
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
                          'Registra un usuario',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'A un click de poder usar la aplicación',
                          style: const TextStyle(color: Color(0xFF6b7280)),
                        ),

                        // Campo input de email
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

                        // Usando el widget personalizado para contraseña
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

                        // Usando el widget personalizado para confirmar contraseña
                        PasswordFormField(
                          name: 'password2',
                          labelText: 'Repite la contraseña',
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(
                              errorText: 'Confirma tu contraseña',
                            ),
                            (value) {
                              // Validación personalizada para que coincidan las contraseñas
                              final password = _formkey
                                  .currentState
                                  ?.fields['password']
                                  ?.value;
                              if (value != password) {
                                return 'Las contraseñas no coinciden';
                              }
                              return null;
                            },
                          ]),
                        ),

                        SizedBox(height: size.height * 0.02),

                        AuthButton(
                          isLoading: isLoading,
                          text: 'Registrarse',
                          onPressed: _handleRegister,
                        ),

                        SizedBox(height: size.height * 0.01),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              LoginScreen.routename,
                            );
                          },
                          child: const Text(
                            '¿Ya tienes una cuenta? Inicia sesion aqui',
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
