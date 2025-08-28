import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/menu_inferior_nav/bottom_nav_bar.dart';
import 'package:my_app/shared/widgets/menu_inferior_nav/bottom_nav_item.dart';

class EmpresaBottomNavBar extends StatelessWidget {
  /// índice seleccionado; por defecto 0
  final int currentIndex;

  const EmpresaBottomNavBar({super.key, this.currentIndex = 0});

  @override
  Widget build(BuildContext context) {
    return BottomNavBar1(
      currentIndex: currentIndex,
      items: [
        BottomNavItem(
          icon: Icons.map,
          label: 'Mapa',
          onTap: () => debugPrint('Ir a Mapa'),
        ),
        BottomNavItem(
          icon: Icons.bar_chart,
          label: 'Reportes',
          onTap: () => debugPrint('Ir a Reportes'),
        ),
        BottomNavItem(
          icon: Icons.directions_car,
          label: 'Conductores',
          onTap: () => debugPrint('Ir a Conductores'),
        ),
      ],
    );
  }
}
