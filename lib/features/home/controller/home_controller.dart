import 'package:flutter/material.dart';
import 'package:my_app/core/services/ubicacion_usuario/ubicacion_usuario.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController {
  final TextEditingController locationController = TextEditingController();

  // cuenta los toques en el icono 📍🗺️
  int tapCount = 0;
  bool showHola = false;

  void handleLocationTap(VoidCallback onChanged) {
    tapCount++;
    if (tapCount == 4) {
      showHola = true;
      onChanged(); // notifica a la vista

      // ⏳ después de 5 segundos ocultamos el texto
      Future.delayed(const Duration(seconds: 5), () {
        showHola = false;
        tapCount = 0;
        onChanged(); // notifica a la vista para que se actualice
      });

    }
  }


  void dispose() {
    locationController.dispose(); // Liberar recursos
  }

  // Borrar ubicacion guardada
  Future<void> borrarUbicacionGuardada() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('lat_guardada');
    await prefs.remove('lng_guardada');
    await prefs.remove('direccion_guardada');
    await prefs.remove('departamento_guardado');
  }


}
