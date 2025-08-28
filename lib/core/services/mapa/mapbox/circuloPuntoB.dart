import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class DestinoCircleManager {
  final MapboxMap _map;
  CircleAnnotationManager? _manager;
  CircleAnnotation? _circle;

  DestinoCircleManager(this._map);

  Future<void> addDestinoCircle(double lat, double lng) async {
    _manager ??= await _map.annotations.createCircleAnnotationManager();

    if (_circle != null) {
      await _manager!.delete(_circle!);
    }

    final circleOptions = CircleAnnotationOptions(
      geometry: Point(coordinates: Position(lng, lat)),
      circleRadius: 6,
      circleColor: Color(0xFFFFFFFF).value,
      circleOpacity: 1,
      circleStrokeWidth: 6,
      circleStrokeColor: Color(0xFF4CAF50).value,
    );

    _circle = await _manager!.create(circleOptions);
  }

  Future<void> borrarTodos() async {
    if (_manager != null && _circle != null) {
      await _manager!.delete(_circle!);
      _circle = null;
    }
  }

  void dispose() {
    _manager = null;
    _circle = null;
  }
}
