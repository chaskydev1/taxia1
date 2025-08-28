import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:flutter/material.dart';

class UserCircleManager {
  final MapboxMap _map;
  CircleAnnotationManager? _manager;

  UserCircleManager(this._map);

  Future<void> addUserCircle(double lat, double lng) async {
    _manager ??= await _map.annotations.createCircleAnnotationManager();

    final circleOptions = CircleAnnotationOptions(
      geometry: Point(coordinates: Position(lng, lat)),
      circleRadius: 6,
      circleColor: Color(0xFFFFFFFF).value,
      circleOpacity: 1,
      circleStrokeWidth: 6,
      circleStrokeColor: Color(0xFF007AFF).value,
    );

    await _manager!.create(circleOptions);
  }

  void dispose() {
    // No hay dispose en CircleAnnotationManager, solo limpiamos la referencia
    _manager = null;
  }
}
