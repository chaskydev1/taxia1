import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_buttons_styles.dart';

/// Widget visual de la caja fija
class CajaFija extends StatelessWidget {
  final VoidCallback? onPressed;
  final String textoBoton;

  const CajaFija({
    Key? key,
    this.onPressed,
    this.textoBoton = "Buscar Taxi con Bs. 15",
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        height: 75,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Colors.black,
              width: 0.3,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ElevatedButton(
                style: ButtonStyles.boton1,
                onPressed: onPressed,
                child: Text(textoBoton),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper para mostrar/ocultar la caja fija como Overlay
class CajaFijaOverlay {
  static OverlayEntry? _overlayEntry;

  static void mostrar(BuildContext context, {VoidCallback? onPressed, String textoBoton = "Buscar Taxi con Bs. 1"}) {
    if (_overlayEntry != null) return;
    final overlay = Overlay.of(context);
    if (overlay == null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: CajaFija(
          onPressed: onPressed,
          textoBoton: textoBoton,
        ),
      ),
    );
    overlay.insert(_overlayEntry!);
  }

  static void ocultar() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  static bool get isVisible => _overlayEntry != null;
}
