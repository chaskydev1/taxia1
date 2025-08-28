import 'package:flutter/material.dart';

import 'widgets/logo_section.dart';
import 'widgets/image_section.dart';
import 'widgets/title_section.dart';
import 'widgets/buttons_section.dart';
import 'widgets/terminos_section.dart';

import 'package:my_app/features/auth/auth_phone/phone_login_page.dart'; //Precargar. Velocidad Botones
import 'package:my_app/features/auth/auth_google/google_login_page.dart'; //Precargar Velocidad Botones

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Control para mostrar o no las precargas
  bool _showPreloaders = true;

  @override
  void initState() {
    super.initState();

    // Después de construir el frame, "esconde" el preloader invisible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _showPreloaders = false;
      });
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  const LogoSection(),
                  const SizedBox(height: 80),
                  const ImageSection(),
                  const SizedBox(height: 24),
                  const TitleSection(),
                  const Spacer(),
                  const ButtonsSection(),
                  const SizedBox(height: 20),
                  const TermsText(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Widget invisible para precargar páginas phone_login y google_login
          if (_showPreloaders)
            Opacity(
              opacity: 0,
              child: Column(
                children: const [
                  PhoneLoginPage(),
                  GoogleLoginPage(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
