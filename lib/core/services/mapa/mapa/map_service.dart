// lib/core/services/mapa/map_service.dart
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:flutter/widgets.dart';

abstract class MapService {
  Future<void> init();
  Future<void> moveTo(double lat, double lng, { double zoom = 17 });
  Widget buildMap({
    double? centerLat,
    double? centerLng,
    VoidCallback? onMoveStart,
    VoidCallback? onMoveEnd,
  });
  Future<Point> getCameraCenter();

  /// Dibuja en el mapa la ruta entre puntoA y puntoB,
  /// **sin** tocar el zoom o la cámara
  Future<void> dibujarRutaDesdeHasta({
    required Point puntoA,
    required Point puntoB,
    BuildContext? context,
  });

  Future<void> agregarMarcadorDestino(Point punto);

  void dispose();
}
