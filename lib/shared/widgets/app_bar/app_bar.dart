// import 'package:my_app/shared/widgets/menu_navegation/menu_nav.dart';
// import 'package:my_app/shared/widgets/menu_navegation/menu_nav_item.dart';
// import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:flutter/material.dart';

enum LeftAction { menu, back, custom }
enum TitleSize { small, big }

class AppBar1 extends StatelessWidget implements PreferredSizeWidget {
  const AppBar1({
    super.key,
    this.titulo,
    this.subtitulo,
    this.iconoIzquierda,
    this.iconoDerecha,
    this.onTapIzquierda,
    this.onTapDerecha,
    this.leftAction = LeftAction.menu,
    this.titleSize  = TitleSize.small,
  });

  final String?  titulo;
  final String?  subtitulo;
  final IconData? iconoIzquierda;
  final IconData? iconoDerecha;
  final VoidCallback? onTapIzquierda;
  final VoidCallback? onTapDerecha;
  final LeftAction leftAction;
  final TitleSize   titleSize;

  void _handleLeftTap(BuildContext ctx) {
    switch (leftAction) {
      case LeftAction.menu:
        Scaffold.of(ctx).openDrawer();
        break;
      case LeftAction.back:
        Navigator.of(ctx).maybePop();
        break;
      case LeftAction.custom:
        if (onTapIzquierda != null) onTapIzquierda!();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final leftIcon = iconoIzquierda ??
        (leftAction == LeftAction.menu ? Icons.menu : Icons.arrow_back);

    final bool hasTitle    = (titulo ?? '').isNotEmpty;
    final bool hasSubtitle = (subtitulo ?? '').isNotEmpty;
    final double titleFont =
        titleSize == TitleSize.big ? 20 : 16;

    return Container(
      height: preferredSize.height,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              // ─── BOTÓN IZQUIERDO ──────────────────────────
              Builder(
                builder: (ctx) => IconButton(
                  icon: Icon(leftIcon, color: Colors.black87),
                  onPressed: () => _handleLeftTap(ctx),
                ),
              ),

              // ─── TÍTULO / SUBTÍTULO ───────────────────────
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  if (hasTitle)
                    Text(
                      titulo!,
                      style: TextStyle(
                        fontSize: titleFont,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (hasTitle && hasSubtitle) const SizedBox(height: 2),
                    if (hasSubtitle)
                      Text(subtitulo!,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.grey),
                          textAlign: TextAlign.center),
                  ],
                ),
              ),

              // ─── BOTÓN DERECHO ────────────────────────────
              if (iconoDerecha != null)
                IconButton(
                  icon: Icon(iconoDerecha, color: Colors.black87),
                  onPressed: onTapDerecha,
                )
              else
                const SizedBox(width: 48),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90);
}
/* Se usa así:
/// menu → para abrir el menú lateral
/// back → para volver atrás
/// custom → para usar un botón personalizado
/// Ejemplo: menu
drawer: Drawer(), // ← menú lateral
appBar: AppBar1(
  titleSize     : TitleSize.big,
  titulo        : 'Información Requerida',
  subtitulo     : 'Subtítulo opcional',
  leftAction    : LeftAction.menu, // back, custom, menu
  iconoIzquierda: Icons.menu,
  iconoDerecha  : Icons.settings,
  onTapDerecha  : () => debugPrint('Ajustes'),
),
/// Ejemplo: back
appBar: AppBar1(
  titleSize     : TitleSize.big,
  titulo        : 'Información Requerida',
  subtitulo     : 'Subtítulo opcional',
  leftAction    : LeftAction.back, // back, custom, menu
  iconoIzquierda: Icons.arrow_back,
  iconoDerecha  : Icons.settings,
  onTapDerecha  : () => debugPrint('Ajustes'),
),
/// Ejemplo: custom
appBar: AppBar1(
  titleSize     : TitleSize.big,
  titulo        : 'Información Requerida',
  subtitulo     : 'Subtítulo opcional',
  leftAction    : LeftAction.custom, // back, custom, menu
  iconoIzquierda: Icons.menu,
  iconoDerecha  : Icons.settings,
  onTapIzquierda: () => debugPrint('Botón personalizado'),
  onTapDerecha  : () => debugPrint('Ajustes'),
),
*/

//***   ICNONOS   ***/
/*
Icons.directions_car           // Auto
Icons.directions_car_filled   // Auto lleno
Icons.electric_car            // Auto eléctrico
Icons.local_taxi              // Taxi
Icons.directions_bus          // Bus
Icons.electric_rickshaw       // Mototaxi eléctrico
Icons.two_wheeler             // Motocicleta
Icons.motorcycle              // Moto
Icons.pedal_bike              // Bicicleta
Icons.directions_boat         // Barco
Icons.airport_shuttle         // Van / Shuttle
Icons.train                   // Tren
Icons.tram                    // Tranvía
Icons.airplanemode_active     // Avión
Icons.local_shipping          // Camión
Icons.fire_truck              // Camión de bomberos
Icons.agriculture             // Tractor
Icons.time_to_leave           // Ícono de salida en auto
*/