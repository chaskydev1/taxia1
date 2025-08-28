import 'package:flutter/material.dart';
import 'contador_tarifa.dart';
import 'package:my_app/shared/theme/app_modal_inferior_style.dart';

Future<void> modalBuscarTaxi({
  required BuildContext context,
  required DraggableScrollableController controller,
  required String tiempoEstimadoFijo,
  required VoidCallback onClose,
}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.transparent,
    enableDrag: false,
    isDismissible: false,
    builder: (context) {
      return ModalInferior2(
        controller: controller,
        tiempoEstimadoFijo: tiempoEstimadoFijo, // Duración del viaje:
        children: const [
          ContadorTarifa(),
          ListTile(
            leading: Icon(Icons.person),
            title: Text(
              "Oferta 1",
              style: TextStyle(color: Colors.black),
            ),
          ),
          ListTile(
            leading: Icon(Icons.local_offer),
            title: Text("Oferta 2"),
          ),
        ],
      );
    },
  ).whenComplete(onClose);
}