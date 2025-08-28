// import 'package:my_app/core/services/mapbox/mapbox_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';//.env
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:flutter/material.dart';
import '../mapa/map_service.dart';
import 'circuloPuntoA.dart';
import 'circuloPuntoB.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MapboxService implements MapService {
  MapboxMap? _map;
  Timer? _debounce;
  double? _initialLat;
  double? _initialLng;
  bool _isInitialized = false;
  bool _wasMoving = false;
  UserCircleManager? _userCircleManager;
  DestinoCircleManager? _destinoCircleManager;

  MapboxService({double? centerLat, double? centerLng}) {
    _initialLat = centerLat;
    _initialLng = centerLng;
  }

  Future<void> agregarMarcadorDestino(Point punto) async {
    if (_map == null) return;
    _destinoCircleManager ??= DestinoCircleManager(_map!);

    // Limpia el marcador anterior si quieres (opcional):
    await _destinoCircleManager!.borrarTodos(); // solo si implementas este método

    await _destinoCircleManager!.addDestinoCircle(
      punto.coordinates.lat.toDouble(),
      punto.coordinates.lng.toDouble(),
    );
  }

  @override
  Future<void> init() async {
    if (_isInitialized) return;
    
    try {
      // 👇 Token modular, usando .env
      final token = dotenv.env['MAPBOX_TOKEN'];
      if (token != null && token.isNotEmpty) {
        MapboxOptions.setAccessToken(token);
        _isInitialized = true;
      } else {
        throw Exception("Mapbox token no encontrado");
      }
    } catch (e) {
      print('❌ Error al inicializar Mapbox: $e');
      rethrow;
    }
  }

  @override
  Future<void> moveTo(double lat, double lng, {double zoom = 14}) async {
    if (_map == null) return;
    
    try {
      await _map!.flyTo(
        CameraOptions(
          center: Point(coordinates: Position(lng, lat)),
          zoom: zoom,
        ),
        MapAnimationOptions(duration: 1000),
      );
    } catch (e) {
      print('❌ Error al mover mapa: $e');
    }
  }
  
  @override
  Widget buildMap({
    double? centerLat,
    double? centerLng,
    VoidCallback? onMoveStart,
    VoidCallback? onMoveEnd,
  }) {

    final double? lat = centerLat ?? _initialLat;
    final double? lng = centerLng ?? _initialLng;
    return MapWidget(
      key: ValueKey("mapWidget_${lat ?? 0}_${lng ?? 0}"),
      //styleUri: "mapbox://styles/mujeresalvolante/cmcw2f89e00yz01qve4b276f3", // Noche estilo personalizado
      styleUri: "mapbox://styles/mujeresalvolante/cmcw1hvs6010g01s47h9f9htu", // Dia estilo personalizado

      cameraOptions: CameraOptions(
        // punto A real
        center: Point(coordinates: Position(centerLng!, centerLat!)),
        zoom: 15,
        // padding superior de 145px para que el "centro" caiga en tu marcador
        padding: MbxEdgeInsets(top: -210, bottom: 0, left: 0, right: 0), // lo sube un poco mas arriba del centro
      ),
      onMapCreated: (mapboxMap) async {
        _map = mapboxMap;
        _configureMapSettings(mapboxMap);

        if (lat != null && lng != null) {
          _userCircleManager ??= UserCircleManager(_map!);
          await _userCircleManager!.addUserCircle(lat, lng);
        }
      },

      onCameraChangeListener: (_) async {
        if (_map == null) return;

        // Notificar inicio de movimiento si no estaba moviéndose antes
        if (!_wasMoving) {
          _wasMoving = true;
          onMoveStart?.call();
        }

        // Reiniciar debounce
        _debounce?.cancel();
        // Obtiene las coordenadas del puntoB
        _debounce = Timer(const Duration(milliseconds: 300), () async {
          _wasMoving = false;
          onMoveEnd?.call(); // Notifica que terminó el movimiento

          final state = await _map!.getCameraState();
          final coords = (state.center.toJson()['coordinates'] as List).cast<double>();
          final lng = coords[0], lat = coords[1];
          print('📍 Cámara idle en lat=$lat, lng=$lng');
        });
      },
    );
  }
  
  @override
  Future<Point> getCameraCenter() async {
    if (_map == null) throw Exception('Mapa no inicializado');
    final state = await _map!.getCameraState();
    return state.center;
  }


@override
Future<void> dibujarRutaDesdeHasta({
  required Point puntoA,
  required Point puntoB,
  BuildContext? context,
}) async {
  final token = dotenv.env['MAPBOX_TOKEN'];
  if (token == null || token.isEmpty) {
    throw Exception("Token de Mapbox no disponible");
  }

  // 📐 Padding dinámico según orientación
  MbxEdgeInsets padding = MbxEdgeInsets(top: 100, bottom: 100, left: 50, right: 50);
  if (context != null) {
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;
    padding = isLandscape
        ? MbxEdgeInsets(top: 150, bottom: 150, left: 100, right: 100)
        : MbxEdgeInsets(top: 375, bottom: 300, left: 50, right: 50);
  }

  // 🎯 Preparamos el framing de la cámara
  final framing = await _map!.cameraForCoordinates(
    [puntoA, puntoB],
    padding,
    0.0,
    0.0,
  );

  // 🚀 Comenzamos animación de cámara (no await)
  final flyFuture = _map!.flyTo(
    framing,
    MapAnimationOptions(duration: 1200),
  );

  // 🌍 En paralelo pedimos la ruta a Mapbox Directions
  final url = Uri.parse(
    'https://api.mapbox.com/directions/v5/mapbox/driving/'
    '${puntoA.coordinates.lng},${puntoA.coordinates.lat};'
    '${puntoB.coordinates.lng},${puntoB.coordinates.lat}'
    '?geometries=geojson&access_token=$token',
  );
  final resFuture = http.get(url);

  // ⏳ Esperamos ambas cosas al mismo tiempo
  final res = await resFuture;
  await flyFuture;

  // ✅ Verificamos respuesta
  if (res.statusCode != 200) {
    throw Exception("Error al obtener ruta: ${res.statusCode}");
  }

  // 🧩 Parseamos la respuesta GeoJSON
  final data = jsonDecode(res.body);
  final geometry = data['routes'][0]['geometry'];
  final geojson = jsonEncode({
    "type": "FeatureCollection",
    "features": [
      {"type": "Feature", "properties": {}, "geometry": geometry}
    ]
  });

  // 🔁 Limpiar capa anterior si existe
  const sourceId = "route_source";
  const layerId = "route_layer";
  try { await _map!.style.removeStyleLayer(layerId); } catch (_) {}
  try { await _map!.style.removeStyleSource(sourceId); } catch (_) {}

  // 🟦 Agregamos la nueva capa de ruta
  await _map!.style.addSource(GeoJsonSource(id: sourceId, data: geojson));
  await _map!.style.addLayer(LineLayer(
    id: layerId,
    sourceId: sourceId,
    lineJoin: LineJoin.ROUND,
    lineCap: LineCap.ROUND,
    lineColor: Colors.blue.value,
    lineWidth: 5.0,
  ));
}


  void _configureMapSettings(MapboxMap mapboxMap) {
    try {
      // Configurar componentes del mapa
      mapboxMap.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
      mapboxMap.logo.updateSettings(LogoSettings(enabled: false));
      mapboxMap.compass.updateSettings(CompassSettings(enabled: false));
      mapboxMap.attribution.updateSettings(AttributionSettings(enabled: false));
      mapboxMap.location.updateSettings(LocationComponentSettings(enabled: false));
    } catch (e) {
      print('❌ Error al configurar mapa: $e');
    }
  }

  void dispose() {
    _debounce?.cancel();
    _map?.dispose();
    _userCircleManager?.dispose();
    _map = null;
    _isInitialized = false;
    _userCircleManager = null;
  }
}
