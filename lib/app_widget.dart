import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // ← NUEVO
import 'package:flutter_modular/flutter_modular.dart';
import 'shared/theme/app_theme.dart';

class AppWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Mi App Modular',
      theme: AppTheme.lightTheme,

      // ▸  A)  Fuerza toda la app a español.
      //     Si prefieres usar el idioma del sistema, elimina `locale: …`
      //     y mantén solo `supportedLocales`.
      locale: const Locale('es', ''),

      // ▸  B)  Idiomas que tu app admite
      supportedLocales: const [
        Locale('es', ''),   // Español
        Locale('en', ''),   // (opcional) Inglés
      ],

      // ▸  C)  Delegados que traen las traducciones de Material/Cupertino
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Modular ↓
      routeInformationParser: Modular.routeInformationParser,
      routerDelegate: Modular.routerDelegate,
    );
  }
}
