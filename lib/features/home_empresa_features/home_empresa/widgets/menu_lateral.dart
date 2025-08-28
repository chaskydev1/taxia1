import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:my_app/shared/widgets/menu_navegation/menu_nav.dart';
import 'package:my_app/shared/widgets/menu_navegation/menu_nav_item.dart';

class EmpresaDrawer extends StatelessWidget {
  final String? fotoPerfilUrl;

  const EmpresaDrawer({super.key, this.fotoPerfilUrl});

  @override
  Widget build(BuildContext context) {
    return MenuNavegacion1(
      urlFotoPerfil: fotoPerfilUrl,
      itemsMenu: [
        DrawerItem(
          icon: Icons.home,
          label: 'Inicio',
          onTap: () {
            Navigator.pop(context);
            debugPrint('Navegar a Inicio');
          },
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Billetera',
          onTap: () => Modular.to.pushNamed('/billetera'),
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Tarifas',
          onTap: () => Modular.to.pushNamed('/tarifas'),
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Datos Empresa',
          onTap: () => Modular.to.pushNamed('/datos-empresa'),
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Taxistas Registrados',
          onTap: () => Modular.to.pushNamed('/taxistas'),
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Documentos',
          onTap: () =>  Modular.to.pushNamed('/documentos'),
        ),
        DrawerItem(
          icon: Icons.history,
          label: 'Usuarios',
          onTap: () => Modular.to.pushNamed('/taxistas'),
        ),
      ],
      botonesInferiores: [
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context);
            debugPrint('Modo Pasajero');
          },
          icon: const Icon(Icons.logout),
          label: const Text('Modo Pasajero'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context);
            debugPrint('Cerrar sesión');
          },
          icon: const Icon(Icons.logout),
          label: const Text('Cerrar sesión'),
        ),
      ],
    );
  }
}
