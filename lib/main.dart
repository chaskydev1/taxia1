import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app_module.dart';
import 'app_widget.dart';
import 'shared/services/firebase_initializer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Necesario antes de await
  await dotenv.load(fileName: ".env");
  try { // Manejo de errores
    await FirebaseInitializer.initialize(); //inicializa firebase core/services/firebase_initializer.dart';
  } catch (e) {
    // Manejo de error
    print('Error inicializando Firebase: $e');
  }

  runApp(
    ModularApp(
      module: AppModule(),
      child: AppWidget()
    )
  );
}
