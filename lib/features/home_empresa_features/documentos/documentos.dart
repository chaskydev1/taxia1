import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/cajas/caja_boton/caja_boton.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:my_app/core/services/data/recibir_docs/recibir_docs.dart';

// NUEVO: servicios para evaluar si el doc ya está completo
import 'package:my_app/shared/services/cuenta_user/cuenta_user.dart';
import 'package:my_app/core/services/doc_store/doc_store_cache.dart';
import 'package:my_app/features/home_empresa_features/pantalla_generica/services/firebase_generic_page_loader.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DocumentosRespaldo extends StatefulWidget {
  const DocumentosRespaldo({super.key});

  @override
  State<DocumentosRespaldo> createState() => _DocumentosRespaldoState();
}

class _DocumentosRespaldoState extends State<DocumentosRespaldo> {
  late final DocumentosDataSource _dataSource;

  List<Map<String, dynamic>> _botones = [];
  bool _didPrefetch = false; // evita precargar más de una vez
  final Map<String, String> _estados = {};

  Future<void> _fetchEstadoOnce(String docId) async {
    if (_estados.containsKey(docId)) return; // evita lecturas repetidas

    try {
      final accountSvc = Modular.get<UserAccountService>();
      final acc = await accountSvc.current();
      if (acc == null) {
        debugPrint('[Estado] no hay usuario autenticado');
        return;
      }

      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(acc.uid)
          .collection('docs')
          .doc(docId)
          .get();

      final data = snap.data();
      final valor = (data?['estado'] as String?)?.trim();

      if (valor == null || valor.isEmpty) {
        // Si no hay estado, dejamos "Pendiente"
        print('[Estado] $docId = (sin valor) -> usando "Pendiente"');
        setState(() {
          _estados[docId] = 'Pendiente';
        });
      } else {
        // ←—— ESTE ES EL PRINT QUE PEDISTE
        print('[Estado] $docId = $valor');
        setState(() {
          _estados[docId] = valor;
        });
      }
    } catch (e) {
      debugPrint('[Estado] error leyendo $docId: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _dataSource = Modular.get<DocumentosDataSource>();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    try {
      final botones = await _dataSource.fetchDocumentos();
      setState(() => _botones = botones);

      // Precargar después del primer frame para tener un BuildContext válido
      if (!_didPrefetch) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _prefetchGenericPages();
        });
      }
    } catch (e) {
      debugPrint('Error al obtener documentos: $e');
    }
  }

  /// PRECARGA: calienta el caché de datos (y las imágenes) de cada GenericPage
  Future<void> _prefetchGenericPages() async {
    if (_botones.isEmpty) return;
    _didPrefetch = true;

    final accountSvc = Modular.get<UserAccountService>();
    final acc = await accountSvc.current();
    if (acc == null) {
      debugPrint('[Preload] usuario no autenticado; se omite precarga');
      return;
    }

    final cache  = Modular.get<DocStoreCache>();
    final loader = GenericPageFirebaseLoader();

    debugPrint('[Preload] inicio: precarga de GenericPage para ${_botones.length} elementos');

    // Secuencial (simple y seguro). Si quieres paralelizar, usa Future.wait con cuidado.
    for (var i = 0; i < _botones.length; i++) {
      final b = _botones[i];
      final id = (b['id'] ?? 'doc_$i').toString();

      debugPrint('[Preload] GenericPage(id=$id): inicio');

      final res = await cache.fetchAndCacheWithSource(
        uid: acc.uid,
        docId: id,
        preferCacheFirst: true, // si ya hay local, lo devuelve y refresca en background
        cacheEnabled: true,     // guarda en teléfono
        remoteFetch: (u, d) => loader.fetch(uid: u, docId: d),
      );

      final origen = (res.source == DocSource.local)
          ? 'LOCAL (TELEFONO)'
          : 'REMOTO (NUBE)';
      debugPrint('[Preload] GenericPage(id=$id): completado — ORIGEN=$origen');

      // Precargar imágenes en la cache de Flutter para mostrar instantáneo
      final files = (res.payload['files'] ?? const {}) as Map<String, dynamic>;
      int precached = 0;
      for (final v in files.values) {
        if (v is String && v.startsWith('http')) {
          try {
            await precacheImage(NetworkImage(v), context);
            precached++;
          } catch (_) {}
        }
      }
      if (precached > 0) {
        debugPrint('[Preload] GenericPage(id=$id): imagenes_precargadas=$precached');
      }
    }

    debugPrint('[Preload] fin: precarga completa');
  }

  // ========= NUEVO: ¿este doc ya está completo para el usuario? =========
  Future<bool> _isDocComplete({
    required String docId,
    required List inputsCfg,
    required List filesCfg,
  }) async {
    // usuario actual
    final accountSvc = Modular.get<UserAccountService>();
    final acc = await accountSvc.current();
    if (acc == null) return false;

    // leemos cache y, si hace falta, remoto
    final cache  = Modular.get<DocStoreCache>();
    final loader = GenericPageFirebaseLoader();
    final snap = await cache.fetchAndCache(
      uid: acc.uid,
      docId: docId,
      preferCacheFirst: true,
      cacheEnabled: true,
      remoteFetch: (u, d) => loader.fetch(uid: u, docId: d),
    );

    final data  = (snap['data']  ?? const {}) as Map<String, dynamic>;
    final files = (snap['files'] ?? const {}) as Map<String, dynamic>;

    // normaliza claves de archivos (igual que al guardar)
    String safeKey(String s) =>
        s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');

    // inputs requeridos completos
    final inputsOk = inputsCfg.every((raw) {
      final m = (raw as Map);
      final required = m['required'] != false; // por defecto requerido
      if (!required) return true;
      final key = (m['key'] ?? m['label'] ?? '').toString();
      final val = (data[key] ?? '').toString().trim();
      return val.isNotEmpty;
    });

    // archivos requeridos con URL (ya subidos)
    final filesOk = filesCfg.every((raw) {
      final m = (raw as Map);
      final required = m['required'] != false; // por defecto requerido
      if (!required) return true;

      final k1 = (m['key'] ?? '').toString();
      final k2 = (m['label'] ?? '').toString();
      final kSafe = safeKey(k1.isNotEmpty ? k1 : k2);

      final url = (files[k1] ?? files[k2] ?? files[kSafe])?.toString() ?? '';
      return url.isNotEmpty;
    });

    return inputsOk && filesOk;
  }
  // ============================== FIN NUEVO ==============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar1(
        titleSize     : TitleSize.big,
        titulo        : 'Documentos de Respaldo',
        leftAction    : LeftAction.back, // back, custom, menu
        iconoIzquierda: Icons.arrow_back,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _botones.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _botones.length,
                itemBuilder: (context, index) {
                  final boton = _botones[index];

                  final id = (boton['id'] ?? boton['key'] ?? boton['label']).toString();
                  _fetchEstadoOnce(id); // dispara lectura (sólo una vez por id)
                  final inputsCfg  = boton['inputs'] ?? [];
                  final filesCfg   = boton['fileSections'] ?? [];

                  return FutureBuilder<bool>(
                    future: _isDocComplete(
                      docId: id,
                      inputsCfg: inputsCfg,
                      filesCfg: filesCfg,
                    ),
                    builder: (context, snap) {
                      final completo = snap.data == true;

                      return Column(
                        children: [
                          CajaBoton(
                            title: boton['title'] ?? 'Sin título',
                            subtitle: boton['screenSubtitle'] ?? '',
                            // leftIcon: Icons.document_scanner,
                            rightIcon: Icons.check_circle,
                            // verde si completo, azul/gris si no
                            rightIconColor: completo ? Colors.green : Colors.blueGrey,
                            textAlign: TextAlign.start,                  // ⬅️ Titulo alineado a la izquierda
                            columnAlignment: CrossAxisAlignment.start,   // ⬅️ Subtítulo alineado a la izquierda
                            estado: _estados[id] ?? "No se ha leído",

                            onTap: () async {
                              debugPrint('[Open] navegando a GenericPage(id=$id) — cache precargado, debería abrir rápido');

                              final result = await Modular.to.pushNamed(
                                '/pantalla-generica',
                                arguments: {
                                  'id' : id, // templateId real
                                  'title': boton['screenTitle'] ?? 'Registro',
                                  'subtitle': boton['screenSubtitle'] ?? 'Subtítulo',
                                  // PASAMOS CONFIG en crudo (sin controllers, sin widgets):
                                  'inputsConfig': inputsCfg,
                                  'fileSectionsConfig': filesCfg,
                                },
                              );

                              // Si GenericPage hace pop con datos, puedes capturarlos aquí:
                              if (result is Map<String, dynamic>) {
                                debugPrint('Regresó data de $id: $result');
                                // Tras guardar, forzamos rebuild para recalcular el color
                                if (mounted) setState(() {});
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}