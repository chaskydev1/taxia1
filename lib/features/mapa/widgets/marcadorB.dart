import 'package:flutter/material.dart';

class MarcadorB extends StatelessWidget {
  final ValueNotifier<double> lineHeightNotifier;
  final ValueNotifier<String> tiempoEstimadoNotifier;

  const MarcadorB({
    super.key,
    required this.lineHeightNotifier,
    required this.tiempoEstimadoNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: Transform.translate(
            offset: const Offset(0, -150),
            child: ValueListenableBuilder<double>(
              valueListenable: lineHeightNotifier,
              builder: (context, height, _) {
                final bool mostrarTexto = height > 25;
                final bool mostrarCirculo = height <= 25;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 🔷 Caja del ícono y texto
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.green, width: 0.4),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.flag, color: Colors.green, size: 32),
                          ),
                          if (mostrarTexto) ...[
                            const SizedBox(width: 4),
                            Flexible(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ValueListenableBuilder<String>(
                                      valueListenable: tiempoEstimadoNotifier,
                                      builder: (context, tiempoTexto, _) {
                                        return Text(
                                          "Duración del viaje: $tiempoTexto",
                                          style: const TextStyle(fontSize: 12, color: Colors.black87),
                                        );
                                      },
                                    ),
                                    const Text(
                                      "Bs5",
                                      style: TextStyle(fontSize: 12, color: Colors.black87),
                                    ),
                                  ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // 🔷 Línea verde animada
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 3,
                      height: height,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(999), // borde totalmente redondeado
                      ),
                    ),

                    // 🔷 Círculo rojo al final de la línea (cuando se mueve)
                    if (mostrarCirculo)
                      Container(
                        margin: const EdgeInsets.only(top: 13),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
