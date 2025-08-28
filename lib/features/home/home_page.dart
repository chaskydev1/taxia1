import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'controller/home_controller.dart';
import 'widgets/appBar_ubicacion.dart';
import 'package:my_app/shared/layout/padding_margin.dart';
import 'package:my_app/shared/widgets/menu_navegation/menu_nav.dart';
import 'package:my_app/shared/widgets/menu_navegation/menu_nav_item.dart';
import 'package:my_app/shared/widgets/cajas/info_card.dart';
import 'package:my_app/features/home/widgets/radiolinea_box.dart';
import 'package:my_app/features/home/widgets/boton_destino.dart';
import 'package:my_app/features/home/widgets/sugerencias_busqueda.dart';
import 'package:my_app/core/services/ubicacion_usuario/ubicacion_usuario.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';
import 'package:my_app/shared/widgets/banners/banner_publicitario/banner_publicitario.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = HomeController();
  final TextEditingController _destinoController = TextEditingController();
  final UbicacionUsuario ubicacionUsuario = UbicacionUsuario();
  String direccionGuardada = 'Tu RadioTaxi';

  @override
  void initState() {
    super.initState();
  }



  @override
  void dispose() {
    _destinoController.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars.navbarUbicacion(
        context: context,
        controller: controller,
        onStateUpdate: () async {
          setState(() {}); 
        },
        direccion: direccionGuardada,  // Aquí se pasa la dirección dinámica
      ),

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
          DrawerItem(
            icon: Icons.chat,
            label: 'Chats',
            onTap: () {
              Navigator.pop(context);
              debugPrint('Navegar a Chats');
            },
          ),
        ],
        botonesInferiores: [
          Boton1(
            label: 'Modo Empresa',
            iconoIzquierdo: Icons.business,
            iconoDerecho: Icons.arrow_forward_ios,
            color: BotonColor.color1,
            borde: BotonBorde.borde1,
            onPressed: () {
              debugPrint('Botón Empresa presionado');
              //Modular.to.pushNamed('/empresa');
              Modular.to.pushNamed('/startup-empresa');
            },
          ),
          const SizedBox(height: 10),
          Boton1(
            label: 'Modo Taxista',
            iconoIzquierdo: Icons.local_taxi,
            iconoDerecho: Icons.arrow_forward_ios,
            color: BotonColor.color1,
            borde: BotonBorde.borde1,
            onPressed: () {
              debugPrint('Botón Taxista presionado');
              Modular.to.pushNamed('/taxista');
            },
          ),
        ],
      ),
        
        body: SingleChildScrollView(
          padding: AppSpacing.container,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (controller.showHola)
              const InfoCard(text: 'user: usuario1'),

              // const SizedBox(height: 15),
              // const ListaRadiolineas(),
              const SizedBox(height: 15),

              BannerPublicidad(
                imagenes: [
                  'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1080',
                  'assets/images/onboarding_bg.jpg',
                  'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?w=1080',
                  'assets/images/onboarding_bg.jpg',
                ],
                autoPlay: true,                     // ← deslizamiento automático
                intervalo: Duration(seconds: 5),    // ← tiempo de deslizamiento
              ),
              /* Recomendaciones para banners:
Relación de aspecto	≈ 3 : 1
Tamaño ideal	1080 × 360 px
Tamaño mínimo	720 × 240 px
Formato	JPG o PNG, ≤ 1 MB
*/
              const SizedBox(height: 15),

              CampoDestino(
                onPressed: () async {
                  // Ejecutar la función obtenerUbicacion40mtrs
                  final resultado = await ubicacionUsuario.obtenerUbicacion40mtrs();

                  if (resultado != null) {
                    print('📍 Ubicación óptima: ${resultado['position'].latitude}, ${resultado['position'].longitude}');
                    print('📍 Dirección: ${resultado['direccion']}');
                    // Actualiza la UI para que aparesca
                    setState(() {
                      direccionGuardada = resultado['direccion'] ?? 'Sin dirección'; // <-- Esto es lo que actualiza el título del AppBar
                    });

                    Modular.to.pushNamed('/mapa', arguments: {
                      'lat': resultado['position'].latitude,
                      'lng': resultado['position'].longitude,
                      'direccion': resultado['direccion'],
                    });
                  } else {
                    print('❌ No se obtuvo permisos para obtener la ubicacion');
                  }
                }
              ),

              const SizedBox(height: 10),

              SugerenciasBusqueda(controller: _destinoController),

// borrar ubicacion
/*
ElevatedButton.icon(
  onPressed: () async {
    await controller.borrarUbicacionGuardada();
    setState(() {
      direccionGuardada = 'Ubicación eliminada';
    });
    print('🗑️ Ubicación borrada de SharedPreferences');
  },
  icon: const Icon(Icons.delete),
  label: const Text('Borrar ubicación guardada'),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
  ),
),
*/
            ],
          ),
        ),
    );
  }
}