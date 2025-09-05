// Widget reutilizable para campos de contraseña
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class PasswordFormField extends StatefulWidget {
  final String name;
  final String labelText;
  final String? Function(String?)? validator;

  const PasswordFormField({
    super.key,
    required this.name,
    required this.labelText,
    this.validator,
  });

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: FormBuilderTextField(
        name: widget.name,
        obscureText: _obscureText,
        validator: widget.validator,
        decoration: InputDecoration(
          label: Text(widget.labelText),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          suffixIcon: IconButton(
            icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          ),
        ),
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
