import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import '../../../../../shared/theme/app_buttons_styles.dart';
import 'modal_inferior2.dart';

class BotonOfertas extends StatelessWidget {
  final VoidCallback mostrarCajaFija;
  final DraggableScrollableController modalController;
  final dynamic mapService;
  final double? puntoALat;
  final double? puntoALng;
  final ValueNotifier<String> tiempoEstimadoNotifier;
  final VoidCallback ocultarCajaFija;
  final ValueNotifier<bool> mostrarMarcadorB;

  const BotonOfertas({
    super.key,
    required this.mostrarCajaFija,
    required this.modalController,
    required this.mapService,
    required this.puntoALat,
    required this.puntoALng,
    required this.tiempoEstimadoNotifier,
    required this.ocultarCajaFija,
    required this.mostrarMarcadorB,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Boton5(
        texto: 'Encontrar Ofertas',
        iconoIzquierdo: Icons.flag,
        iconoDerecho: Icons.arrow_forward,
        mostrarSeparador: true,
        onPressed: () async {
          mostrarCajaFija();
          mostrarMarcadorB.value = false;

          await modalController.animateTo(
            0.12,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
          );

          await Future.delayed(const Duration(milliseconds: 50));

          final puntoB = await mapService.getCameraCenter();
          await mapService.agregarMarcadorDestino(puntoB);
          await mapService.dibujarRutaDesdeHasta(
            context: context,
            puntoA: Point(coordinates: Position(puntoALng!, puntoALat!)),
            puntoB: puntoB,
          );
          final tiempoCapturado = tiempoEstimadoNotifier.value;
          final nuevoController = DraggableScrollableController();

          await modalBuscarTaxi(
            context: context,
            controller: nuevoController,
            tiempoEstimadoFijo: tiempoCapturado,
            onClose: () {
              // Al cerrarse el modal, oculta la caja fija y vuelve a mostrar el marcador
              ocultarCajaFija();
              mostrarMarcadorB.value = true;
            },
          );
        },
      ),
    );
  }
}