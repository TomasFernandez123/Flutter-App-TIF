import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class AuthTextField extends StatelessWidget {
  final String name;
  final String label;
  final String? Function(String?)? validator;

  const AuthTextField({
    super.key,
    required this.name,
    required this.label,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: FormBuilderTextField(
        name: name,
        decoration: InputDecoration(
          label: Text(label),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
        validator: validator,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
