import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:my_app/shared/theme/app_buttons_styles.dart';
import 'package:my_app/shared/services/auth_service.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final auth = Modular.get<AuthService>(); // Iniciar sesion con google

    return Column(
      children: [
        // Botón Teléfono
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Modular.to.pushNamed('/phone-login');
              print('boton presionado');
            },
            child: const Text('📱 Continuar con teléfono'),
          ),
        ),

        const SizedBox(height: 12),

        /*
        // Botón Facebook
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              // controller.loginWithFacebook();
            },
            style: ButtonStyles.facebookButtonStyle,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icon/facebook.png',
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 12),
                const Text('Continuar con Facebook'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        */

        // Botón Google
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () async {
              try {
                await auth.signInWithGoogle(); // 🡄 Esto abre el selector de cuentas de Google

                Modular.to.pushNamed('/google-login'); // 🡄 navegás al google_login_page.dart
              } catch (e) {
                print('Error al iniciar sesión con Google: $e');
              }
              //Modular.to.pushNamed('/google-login');
            },
            style: ButtonStyles.botonGoogle,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icon/google_logo.png',
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 12),
                const Text('Continuar con Google'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
