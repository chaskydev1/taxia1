import 'package:flutter/material.dart';

class TextInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? Function(String?)? validator;

  const TextInput({
    super.key,
    required this.controller,
    this.label = '',
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
      ),
      validator: validator,
    );
  }
}

/* Ejemplo de uso:
final _nameCtrl = TextEditingController();
TextInput(
  controller: _nameCtrl,
  label: 'Nombre',
  prefixIcon: Icons.person,   // opcional
  suffixIcon: Icons.check_circle, // opcional
  keyboardType: TextInputType.name, // opcional
  validator: (value) {
    if (value == null || value.isEmpty) return 'Requerido';
    return null; // o cualquier otra validación
  },
),
*/