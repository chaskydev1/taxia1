import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_colors.dart';

class TitleSection extends StatelessWidget {
  final String phone; // Guarda el numero y lo muestra
  // Recibe el numero this.phone y se lo pasas a phone
  const TitleSection({Key? key, required this.phone}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center, // Centra horizontalmente
        children: [
          const SizedBox(height: 16),
          const Text(
            'Ingrese el código',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Te enviamos un código a $phone',
            style: const TextStyle(fontSize: 16, color: AppColors.placeholder),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
