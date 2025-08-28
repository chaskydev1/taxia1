import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'widgets/KpiSelector.dart';
import 'widgets/menu_lateral.dart';
import 'widgets/nav_bar.dart';
import 'pages/en_curso/en_curso_page.dart';
import 'pages/completados/completados_page.dart';

import 'package:my_app/features/home_taxi_features/home_taxi/pages/home_pendiente/home_pendiente_pages.dart';
import 'package:my_app/features/home_taxi_features/home_taxi/pages/home_manual/home_manual_pages.dart';
import 'package:my_app/features/home_taxi_features/home_taxi/pages/home_auto/home_auto_page.dart';

enum HomeTaxiEstado { pendiente, manual, auto, aprobado, otro }

class HomeTaxista extends StatefulWidget {
  const HomeTaxista({super.key});

  @override
  State<HomeTaxista> createState() => _HomeTaxistaState();
}

class _HomeTaxistaState extends State<HomeTaxista> {
  // Estado que determina qué pantalla mostrar.
  HomeTaxiEstado estadoTaxi = HomeTaxiEstado.aprobado; // pendiente aprobado

  // ------- controles para el PageView / KPI -------
  final PageController _page = PageController();
  int _kpiIndex = 0; // 0 = Pendientes, 1 = En curso, 2 = Completados

  @override
  void dispose() {
    _page.dispose();          // ¡importante liberar!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    late final Widget contenido;
    // Dentro de _HomeTaxiState en home_Taxi_page.dart
    switch (estadoTaxi) {
      case HomeTaxiEstado.pendiente:
        contenido = const HomeTaxiPending();
        break;
      case HomeTaxiEstado.manual:
        contenido = HomeManualPages(
          onChangeMode: () {
            setState(() {
              estadoTaxi = HomeTaxiEstado.auto;
            });
          },
        );
        break;
      case HomeTaxiEstado.auto:
        contenido = HomeTaxiAuto(
          
          onChangeMode: () {
            setState(() {
              estadoTaxi = HomeTaxiEstado.manual;
            });
          },
        );
        break;
      case HomeTaxiEstado.aprobado:
        // Puedes tratar 'aprobado' como 'manual' o según tu lógica
        contenido = HomeManualPages(
          onChangeMode: () {
            setState(() {
              estadoTaxi = HomeTaxiEstado.auto;
            });
          },
        );
        break;
      case HomeTaxiEstado.otro:
        contenido = const Center(child: Text('Otro estado'));
        break;
    }

    return Scaffold(
      appBar: AppBar1(
        titleSize     : TitleSize.big,
        titulo: "Modo Taxista",
        leftAction    : LeftAction.menu, // back, custom, menu
        iconoIzquierda: Icons.menu,
        iconoDerecha: Icons.business,
        onTapDerecha  : () => debugPrint('Ajustes'),
      ),

      drawer: const TaxiDrawer(
        fotoPerfilUrl: 'https://tu-servidor.com/foto.jpg',
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          KpiSelector(
            pendientes: '3',
            enCurso: '5',
            completados: '27',
            currentIndex: _kpiIndex,          // ← resalta la ficha activa
            onTap: (i) {                     // ← tocar ficha cambia página
              setState(() => _kpiIndex = i);
              _page.animateToPage(
                i,
                duration: const Duration(milliseconds: 250),
                curve: Curves.ease,
              );
            },
          ),
          const Divider(),
          Expanded(
            child: PageView(
              controller: _page,
              onPageChanged: (i) => setState(() => _kpiIndex = i),
              children: [
                // 0 → pantalla condicional (Pendientes)
                contenido,
                // 1 → En curso
                const EnCursoPage(),
                // 2 → Completados
                const CompletadosPage(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const TaxiBottomNavBar(),
    );
  }
}
