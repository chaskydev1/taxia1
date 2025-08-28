import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_modular/flutter_modular.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo completa
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding_bg.jpg', 
              fit: BoxFit.cover,
            ),
          ),

          // Capa con contenido (texto + botón)
          Positioned.fill(
            child: Container(
              color: AppColors.oscureceImg,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 3),

                    Text(
                      "Bienvenido a ChaskyTaxi",
                      style: TextStyle(
                        color: AppColors.tituloOnboarding,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "Tu nueva forma rápida y segura de moverte por la ciudad.",
                      style: TextStyle(
                        color: AppColors.parrafoOnboarding,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const Spacer(flex: 2),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('seen_onboarding', true);
                          Modular.to.navigate('/login');
                        },
                        child: const Text('Continuar'),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
