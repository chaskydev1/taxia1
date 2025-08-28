// import 'package:my_app/shared/widgets/menu_navegation/menu_nav.dart';
import 'package:flutter/material.dart';
import 'menu_nav_item.dart';

class MenuNavegacion1 extends StatelessWidget {
  final String? urlFotoPerfil;
  final List<DrawerItem> itemsMenu; // 👈 nuevo parámetro
  final List<Widget> botonesInferiores;

  const MenuNavegacion1({
    super.key,
    this.urlFotoPerfil,
    required this.itemsMenu,
    this.botonesInferiores = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Encabezado
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, 50, 16, 16), // izq, arr, der, aba
            color: Colors.blue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (urlFotoPerfil != null)
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(urlFotoPerfil!),
                  )
                else
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 50, color: Colors.black54),
                  ),
                const SizedBox(height: 10),
                const Text(
                  'Menú Azul',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),

          // Lista de ítems
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: itemsMenu.map((item) {
                return ListTile(
                  leading: Icon(item.icon),
                  title: Text(item.label),
                  onTap: item.onTap,
                );
              }).toList(),
            ),
          ),

          // Botones inferiores personalizados
          if (botonesInferiores.isNotEmpty)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(
                top: BorderSide(color: Colors.black45, width: 1),
              ),
            ),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: botonesInferiores,
            ),
          ),
        ],
      ),
    );
  }
}

/*Metodo de Uso:
drawer: MenuNavegacion1(
  urlFotoPerfil: 'https://tu-servidor.com/foto.jpg',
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
      label: 'Historial',
      onTap: () {
        Navigator.pop(context);
        debugPrint('Navegar a Historial');
      },
    ),
  ],
  botonesInferiores: [
    ElevatedButton.icon(
      onPressed: () {
        Navigator.pop(context);
        debugPrint('Cerrar sesión');
      },
      icon: const Icon(Icons.logout),
      label: const Text('Cerrar sesión'),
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
),
*/