// lib/features/home/widgets/sugerencias_busqueda.dart
import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_caja_style.dart';
import 'package:my_app/shared/theme/app_colors.dart';

class SugerenciasBusqueda extends StatelessWidget {
  final TextEditingController controller;
  final void Function()? onUpdate;

  const SugerenciasBusqueda({
    super.key,
    required this.controller,
    this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> sugerencias = [
      'Plaza Principal',
      'Aeropuerto',
      'Estación Central',
      'Terminal - Cochabamba',
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sugerencias.length,
      itemBuilder: (context, index) {
        final suggestion = sugerencias[index];
        return GestureDetector(
          onTap: () {
            controller.text = suggestion;
            if (onUpdate != null) onUpdate!();
          },
          child: Caja1(
            icono: const Icon(Icons.location_on, color: AppColors.iconGps),
            titulo: suggestion,
            subtitulo: 'Cochabamba - Bolivia',
          ),
        );
      },
    );
  }
}