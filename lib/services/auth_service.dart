import 'package:supabase_flutter/supabase_flutter.dart';

class AuthResult {
  final bool success;
  final String? message;
  final String? errorCode;

  AuthResult.success({this.message}) : success = true, errorCode = null;
  AuthResult.error({required this.message, this.errorCode}) : success = false;
}

class AuthService {
  static final SupabaseClient supabase = Supabase.instance.client;

  static Future<AuthResult> signUp({
    required String email,
    required String password,
  }) async {
    try {
      await supabase.auth.signUp(password: password, email: email);
      return AuthResult.success(
        message: 'Usuario creado exitosamente, confirme su correo electronico',
      );
    } on AuthException catch (e) {
      switch (e.message) {
        case 'User already registered':
          return AuthResult.error(message: 'Este email ya está registrado');
        case 'Invalid email':
          return AuthResult.error(message: 'Email inválido');
        case 'Password should be at least 6 characters':
          return AuthResult.error(message: 'Contraseña muy corta');
        default:
          return AuthResult.error(message: 'Error: ${e.message}');
      }
    } catch (e) {
      return AuthResult.error(message: 'Error en la conexion');
    }
  }

  static Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user != null) {
        return AuthResult.success(message: 'Inicio de sesión exitoso');
      } else {
        return AuthResult.error(
          message: 'Error al iniciar sesión: Usuario no encontrado',
        );
      }
    } on AuthException catch (e) {
      switch (e.message) {
        case 'Invalid login credentials':
          return AuthResult.error(message: 'Email o contraseña incorrectos');
        case 'Email not confirmed':
          return AuthResult.error(message: 'Debes confirmar tu email primero');
        case 'Too many requests':
          return AuthResult.error(
            message: 'Demasiados intentos. Espera un momento',
          );
        case 'User not found':
          return AuthResult.error(message: 'Usuario no encontrado');
        default:
          return AuthResult.error(
            message: 'Error de autenticación: ${e.message}',
          );
      }
    } catch (e) {
      return AuthResult.error(message: 'Error en la conexion');
    }
  }
}
