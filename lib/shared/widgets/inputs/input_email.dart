// import 'package:my_app/shared/widgets/inputs/input_email.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({
    super.key,
    required this.controller,
    required this.label,
    this.prefixIcon,
    this.suffixIcon,
    this.autoValidate = false,
  });

  final TextEditingController controller;
  final String label;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool autoValidate;

  // Regex y validador
  static final _emailRx =
      RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');

  String? _validator(String? v) {
    if (v == null || v.isEmpty) return 'Requerido';
    if (!_emailRx.hasMatch(v)) return 'Formato inválido';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      autovalidateMode: autoValidate
          ? AutovalidateMode.onUserInteraction
          : AutovalidateMode.disabled,
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          RegExp(r'[A-Za-z0-9@._%+\-]'),
        ),
      ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
      ),
      validator: _validator,
    );
  }
}

/* Ejemplo de uso:
final _emailCtrl = TextEditingController();
EmailInput(
  controller: _emailCtrl,
  label: 'Correo',
  prefixIcon: Icons.email,   // opcional
  suffixIcon: Icons.check_circle, // opcional
  autoValidate: true,        // opcional
),
*/
