import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:my_app/core/services/mapa/mapa/map_service.dart';
import 'package:my_app/core/services/mapa/mapbox/mapbox_service.dart';
import 'package:my_app/shared/theme/app_modal_inferior_style.dart';
import 'package:my_app/shared/theme/app_buttons_styles.dart';
import 'screen_buscadores/screen_buscadores.dart';
import 'widgets/marcadorB.dart';
import 'package:my_app/shared/theme/app_buttons_styles.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:my_app/core/services/ditanceAyB/distanceAyB.dart';
import 'dart:math';
import 'widgets/caja_fija.dart';
import 'widgets/boton_ofertas.dart';

class PantallaMapa extends StatefulWidget {
  const PantallaMapa({super.key});

  @override
  State<PantallaMapa> createState() => _PantallaMapaState();
}

class _PantallaMapaState extends State<PantallaMapa> {
  final ValueNotifier<double> lineHeightNotifier = ValueNotifier(80.0);
  final ValueNotifier<String> tiempoEstimadoNotifier = ValueNotifier("...");
  final ValueNotifier<bool> mostrarMarcadorB = ValueNotifier(true);
  final DraggableScrollableController _modalController = DraggableScrollableController();
  MapService? _mapService;
  Widget? _mapWidget;
  bool _mapReady = false;
  double? puntoALat;
  double? puntoALng;
  String direccionGuardada = 'Cargando...';
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _inicializarMapa();
  }

/// Calcula el nivel de zoom necesario para que un delta en grados (maxDelta)
/// ocupe todo el ancho de la pantalla en píxeles (screenWidthPx).
double calcularZoomParaDelta(double maxDelta, double screenWidthPx) {
  // 256 es el tamaño de tile estándar de Mapbox
  return log(360 * screenWidthPx / (256 * maxDelta)) / ln2;
}

void _mostrarCajaFija() {
  CajaFijaOverlay.mostrar(
    context,
    onPressed: () {
      print("Botón 1 presionado");
    },
    textoBoton: "Buscar Taxi con Bs. 15",
  );
}

void _ocultarCajaFija() {
  CajaFijaOverlay.ocultar();
}



  Future<void> _inicializarMapa() async {
    try {
      _mapService = MapboxService();
      await _mapService!.init();
      // Recibiendo Lat, Lng y direccion
      final args = Modular.args.data;
      final newLat = (args['lat'] as num?)?.toDouble();
      final newLng = (args['lng'] as num?)?.toDouble();
      final nuevaDireccion = args['direccion'] as String?;

      if (mounted && newLat != null && newLng != null) {
        setState(() {
          puntoALat = newLat;
          puntoALng = newLng;
          direccionGuardada = nuevaDireccion ?? 'Sin dirección';
          _mapReady = true;
          
          _mapWidget = _mapService!.buildMap(
            centerLat: puntoALat,
            centerLng: puntoALng,
            onMoveStart: () {
              lineHeightNotifier.value = 25.0;
            },
            onMoveEnd: () async {
              lineHeightNotifier.value = 40.0;
              
              // Obtiene el calculo entre punto A y B
              if (puntoALat != null && puntoALng != null) {
                final distanciaKm = await DistanceHelper.calcularDistanciaKmDesdeMapa(//Obtiene el puntoB usando mapService.getCameraCenter(
                  mapService: _mapService!,
                  // Se pasa el PuntoA a distenceAyB.dart
                  latA: puntoALat!,
                  lngA: puntoALng!,
                );
                print('📏 Distancia entre A y B: ${distanciaKm.toStringAsFixed(2)} km');

                final tiempoEstimadoMin = await DistanceHelper.estimarTiempoDesdeMapa(
                  mapService: _mapService!,
                  latA: puntoALat!,
                  lngA: puntoALng!,
                );
                tiempoEstimadoNotifier.value = "${tiempoEstimadoMin.toStringAsFixed(0)} min";
                print('🕒 Tiempo estimado: ${tiempoEstimadoMin.toStringAsFixed(0)} minutos');

              }
            }
          );
        });
      }
    } catch (e) {
      print('❌ Error al inicializar mapa: $e');
    }
  }

  void _abrirModalSeleccionPunto(BuildContext context, {required String foco}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => ModalPantallaCompleta(focoInicial: foco),
    );
  }

  @override
  void dispose() {
    _ocultarCajaFija();
    _mapService?.dispose();
    _mapService = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_mapReady || _mapService == null || puntoALat == null || puntoALng == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    //_mapWidget ??= _mapService!.buildMap(centerLat: lat, centerLng: lng);

    return WillPopScope(
      onWillPop: () async {
        _ocultarCajaFija();
        return true;
      },
      child: Scaffold(
        body: Stack(
          children: [
            _mapWidget!, // El mapa

            // 🔴 Línea vertical fija en el centro
            ValueListenableBuilder<bool>(
              valueListenable: mostrarMarcadorB,
              builder: (context, visible, _) {
                return visible
                    ? MarcadorB(
                        lineHeightNotifier: lineHeightNotifier,
                        tiempoEstimadoNotifier: tiempoEstimadoNotifier,
                      )
                    : const SizedBox.shrink();
              },
            ),

            // 🔲 Caja con 2 botones
            Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: SafeArea(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      InputFalso(
                        label: direccionGuardada,
                        prefixIcon: Container(
                          margin: const EdgeInsets.all(0),
                          padding: const EdgeInsets.all(0),
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.blue, width: 7),
                          ),
                        ),
                        onTap: () {
                          _abrirModalSeleccionPunto(context, foco: 'A');
                        },
                      ),
                      const SizedBox(height: 4),

                      Divider(
                        color: Colors.grey, // o Colors.grey[300]
                        thickness: 1,       // grosor de la línea
                        height: 0.5,          // espacio vertical total que ocupa
                      ),
                      const SizedBox(height: 4),
                      
                      InputFalso(
                        label: '¿A dónde vas?',
                        prefixIcon: Container(
                          margin: const EdgeInsets.all(0),
                          padding: const EdgeInsets.all(0),
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.green, width: 7),
                          ),
                        ),
                        onTap: () {
                          _abrirModalSeleccionPunto(context, foco: 'B');
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ⚪ Modal inferior u otros componentes
            ModalInferior1(
              controller: _modalController,
              children: [
                BotonOfertas(
                  mostrarCajaFija: _mostrarCajaFija,
                  modalController: _modalController,
                  mapService: _mapService,
                  puntoALat: puntoALat,
                  puntoALng: puntoALng,
                  tiempoEstimadoNotifier: tiempoEstimadoNotifier,
                  ocultarCajaFija: _ocultarCajaFija,
                  mostrarMarcadorB: mostrarMarcadorB,
                ),

                const SizedBox(height: 8), // Espacio entre botón y texto

                const Text(
                  "Texto informativo debajo del botón.",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
