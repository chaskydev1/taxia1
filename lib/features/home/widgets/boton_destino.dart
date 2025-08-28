import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_colors.dart';
import 'package:my_app/shared/localization/all_texts.dart';
import 'package:my_app/shared/theme/app_buttons_styles.dart';

class CampoDestino extends StatelessWidget {
  final VoidCallback onPressed;

  const CampoDestino({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Boton5(
      onPressed: onPressed,
      texto: AllTexts.campoDestinoHint,
      iconoIzquierdo: Icons.flag,
      colorFondo: Colors.red,        // Fondo rojo
      colorBorde: Colors.red,        // Borde rojo
      colorIcono: Colors.white,      // Iconos blancos
      colorTexto: Colors.white,      // Texto blanco
      mostrarSeparador: false,       // Ocultar separador si no lo necesitas
    );
  }
}