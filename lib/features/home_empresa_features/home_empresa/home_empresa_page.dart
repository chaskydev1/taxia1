import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'widgets/KpiSelector.dart';
import 'widgets/menu_lateral.dart';
import 'widgets/nav_bar.dart';
import 'pages/en_curso/en_curso_page.dart';
import 'pages/completados/completados_page.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as auth;

import 'package:my_app/features/home_empresa_features/home_empresa/pages/home_pendiente/home_pendiente_pages.dart';
import 'package:my_app/features/home_empresa_features/home_empresa/pages/home_manual/home_manual_pages.dart';
import 'package:my_app/features/home_empresa_features/home_empresa/pages/home_auto/home_auto_page.dart';

// ⬇️ Importa tu servicio re-exportado
import 'package:my_app/core/services/user_empresa/empresa.dart';

// Estado de pantalla (LOCAL)
enum HomeEmpresaModo { manual, auto, otro }

class HomeEmpresa extends StatefulWidget {
  const HomeEmpresa({super.key});

  @override
  State<HomeEmpresa> createState() => _HomeEmpresaState();
}


class _HomeEmpresaState extends State<HomeEmpresa> {
  // 1) Remoto: empieza como pendiente hasta que llegue Firestore
  RemotoEmpresaEstado _estadoRemoto = RemotoEmpresaEstado.pendiente;

  // 2) Local: navegación interna
  HomeEmpresaModo _modo = HomeEmpresaModo.manual;

  late final EmpresaService _empresaService;
  StreamSubscription<RemotoEmpresaEstado>? _sub;

  // ------- controles para el PageView / KPI -------
  final PageController _page = PageController();
  int _kpiIndex = 0; // 0 = Pendientes, 1 = En curso, 2 = Completados

  @override
  void initState() {
    super.initState();
    _empresaService = EmpresaService(FirebaseEmpresaAdapter());

    // Trae el uid como prefieras (aquí con FirebaseAuth).
    final uid = auth.FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      // Opción recomendada: escuchar en tiempo real
      _sub = _empresaService.watchEstadoRemoto(uid).listen((estado) {
        if (!mounted) return;
        setState(() => _estadoRemoto = estado);
      });

      // Si quisieras solo leer una vez:
      // _empresaService.estadoRemoto(uid).then((estado) {
      //   if (!mounted) return;
      //   setState(() => _estadoRemoto = estado);
      // });
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    late final Widget contenido;

    // Gating por estado remoto:
    if (_estadoRemoto == RemotoEmpresaEstado.pendiente) {
      contenido = const HomeEmpresaPending();
    } else {
      // Aprobado ⇒ deja que el modo local decida
      switch (_modo) {
        case HomeEmpresaModo.manual:
          contenido = HomeManualPages(
            onChangeMode: () => setState(() => _modo = HomeEmpresaModo.auto),
          );
          break;
        case HomeEmpresaModo.auto:
          contenido = HomeEmpresaAuto(
            onChangeMode: () => setState(() => _modo = HomeEmpresaModo.manual),
          );
          break;
        case HomeEmpresaModo.otro:
          contenido = const Center(child: Text('Otro estado'));
          break;
      }
    }

    return Scaffold(
      appBar: AppBar1(
        titleSize     : TitleSize.big,
        titulo: "Modo Empresa",
        leftAction    : LeftAction.menu, // back, custom, menu
        iconoIzquierda: Icons.menu,
        iconoDerecha: Icons.business,
        onTapDerecha  : () => debugPrint('Ajustes'),
      ),

      drawer: const EmpresaDrawer(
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
      bottomNavigationBar: const EmpresaBottomNavBar(),
    );
  }
}
