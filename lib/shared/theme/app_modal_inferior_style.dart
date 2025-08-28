// import 'package:my_app/shared/theme/app_modal_inferior_style.dart';
import 'package:flutter/material.dart';

class ModalInferior1 extends StatelessWidget {
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final List<Widget> children;
  final DraggableScrollableController? controller;

  const ModalInferior1({
    Key? key,
    this.initialChildSize = 0.28,
    this.minChildSize = 0.105,
    this.maxChildSize = 0.38,
    required this.children,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: controller,
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey.shade100],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
            children: [
              const SizedBox(height: 10),  // un poco de espacio arriba si quieres
              ...children,
              const SizedBox(height: 0),
            ],
          ),
        );
      },
    );
  }
}
/*
// 📝 Ejemplo de uso básico de ModalInferior1:
ModalInferior1(
  children: [
    Padding(
      padding: EdgeInsets.all(16),
      child: Text("Contenido aquí"),
    ),
  ],
)

*/

class ModalInferior2 extends StatelessWidget {
  final DraggableScrollableController? controller;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final List<Widget> children;
  final String tiempoEstimadoFijo;

  const ModalInferior2({
    Key? key,
    this.initialChildSize = 0.35,
    this.minChildSize = 0.35,
    this.maxChildSize = 0.35,
    required this.children,
    this.controller,
    required this.tiempoEstimadoFijo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: controller,
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      expand: false,
      builder: (context, scrollController) {
        return NotificationListener<DraggableScrollableNotification>(
          onNotification: (notification) {
            // Cuando el usuario desliza hasta abajo, evitamos que desaparezca
            if (notification.extent <= minChildSize + 0.01) {
              controller?.jumpTo(minChildSize); // Lo fijamos en el mínimo
              return true;
            }
            return false;
          },
          child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              children: [
                // ✅ Texto con tiempo fijo
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Text(
                    "Duración del viaje: $tiempoEstimadoFijo",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),

                // El resto de widgets pasados como children
                ...children,
              ],
            ),
          ),
        );
      },
    );
  }
}
/*
// 📝 Ejemplo de uso básico de ModalInferior2:
ModalInferior2(
  children: [
    Padding(
      padding: EdgeInsets.all(16),
      child: Text("Contenido aquí"),
    ),
  ],
)

*/

