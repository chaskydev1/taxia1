import 'dart:io';

import 'package:flutter/material.dart';
// Widgets compartidos
import 'package:my_app/shared/widgets/cajas/subir_foto/subir_foto.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:my_app/shared/widgets/inputs/input_text.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';
import 'package:my_app/shared/widgets/botones/btn_fijo_abajo.dart';
import 'package:my_app/shared/widgets/overlays/cargando.dart';

// Capa negocio (sin SDKs aquí)
import 'package:my_app/core/services/user_empresa/empresa_model.dart';  // modelo Empresa

// Capa datos (SDKs aquí) Trae datos empresa de nube/cache y rellena controllers
import 'package:my_app/core/services/empresa_cache_remote/empresa_cache_remote.dart';


class DatosEmpresaPage extends StatefulWidget {
  const DatosEmpresaPage({super.key});

  @override
  State<DatosEmpresaPage> createState() => _DatosEmpresaPageState();
}

class _DatosEmpresaPageState extends State<DatosEmpresaPage> {
  late final TextEditingController _nameEmpresaCtrl;
  late final TextEditingController _namePropietarioCtrl;
  late final TextEditingController _nameCelularCtrl;
  late final TextEditingController _nameEmailCtrl;

  // Soporte para subir logo (File o bytes si lo necesitas en el futuro)
  File? _logoFile;

  Empresa? _empresa;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _nameEmpresaCtrl = TextEditingController();
    _namePropietarioCtrl = TextEditingController();
    _nameCelularCtrl = TextEditingController();
    _nameEmailCtrl = TextEditingController();
    _cargarEmpresa(); // cache → nube → cache (y rellena controllers)
  }

  Future<void> _cargarEmpresa() async {
    final res = await EmpresaSmart.load(
      fields: {'email','nombreEmpresa','representante','telefono','logoUrl'},//Se guarda en la cache
      preferCache: true,// si es true primero cache, si es false va a la nube
      fillControllers: true,// si es true rellena los controllers, si es false no los toca
      nombreCtrl: _nameEmpresaCtrl,
      propietarioCtrl: _namePropietarioCtrl,
      celularCtrl: _nameCelularCtrl,
      emailCtrl: _nameEmailCtrl,
    );
    if (!mounted) return;
    setState(() {
      _empresa = res.empresa;
      _cargando = false;
    });
  }

  Future<void> _actualizarEmpresa() async {
    Cargando.show(context, message: "Guardando...");
    final ok = await EmpresaUpdate.saveFromUI(
      nombreCtrl: _nameEmpresaCtrl,
      propietarioCtrl: _namePropietarioCtrl,
      celularCtrl: _nameCelularCtrl,
      emailCtrl: _nameEmailCtrl,
      // si _logoFile es null, no cambia el logo en la nube
      logoFile: _logoFile,
      // no hace falta pasar logoBytes ni logoFileName cuando usas File
      cacheFields: const {'email', 'nombreEmpresa', 'representante', 'telefono', 'logoUrl'},
    );
    Cargando.hide();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Datos actualizados' : 'Error al actualizar')),
    );

    // Refresca desde cache para reflejar logoUrl, etc.
    if (ok) {
      final res = await EmpresaSmart.load(
        preferCache: true,
        fillControllers: true,
        nombreCtrl: _nameEmpresaCtrl,
        propietarioCtrl: _namePropietarioCtrl,
        celularCtrl: _nameCelularCtrl,
        emailCtrl: _nameEmailCtrl,
      );
      if (!mounted) return;
      setState(() {
        _empresa = res.empresa;
        // Si querés, limpia el file local seleccionado
        // _logoFile = null;
      });
    }
  }

  @override
  void dispose() {
    _nameEmpresaCtrl.dispose();
    _namePropietarioCtrl.dispose();
    _nameCelularCtrl.dispose();
    _nameEmailCtrl.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    // Muestra indicador de carga mientras trae datos
    if (_cargando) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return ScaffoldConBottom(
      appBar: AppBar1(
        titleSize     : TitleSize.big,
        titulo        : 'Datos de la Empresa',
        leftAction    : LeftAction.back, // back, custom, menu
        iconoIzquierda: Icons.arrow_back,
        iconoDerecha  : Icons.settings,
        onTapDerecha  : () => debugPrint('Ajustes'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // --- LOGO (visual) ---
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SubirFotoWidget(
                    icono: Icons.upload,
                    texto: 'Subir logo',
                    initialUrl: _empresa?.logoUrl,   // ⬅️ aquí va la url remota (NUBE)
                    // Usamos tu callback existente
                    onPicked: (file) {
                      setState(() {
                        _logoFile = file; // guardamos el File para subirlo luego
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            TextInput(
              controller: _nameEmpresaCtrl,
              label: 'Nombre Empresa',
              keyboardType: TextInputType.name, // opcional
              validator: (value) {
                if (value == null || value.isEmpty) return 'Requerido';
                return null; // o cualquier otra validación
              },
            ),
            const SizedBox(height: 16),
            TextInput(
              controller: _namePropietarioCtrl,
              label: 'Propietario',
              keyboardType: TextInputType.name, // opcional
              validator: (value) {
                if (value == null || value.isEmpty) return 'Requerido';
                return null; // o cualquier otra validación
              },
            ),
            const SizedBox(height: 16),
            TextInput(
              controller: _nameCelularCtrl,
              label: 'Celular',
              keyboardType: TextInputType.name, // opcional
              validator: (value) {
                if (value == null || value.isEmpty) return 'Requerido';
                return null; // o cualquier otra validación
              },
            ),
            const SizedBox(height: 16),
            TextInput(
              controller: _nameEmailCtrl,
              label: 'Correo Electrónico',
              keyboardType: TextInputType.name, // opcional
              validator: (value) {
                if (value == null || value.isEmpty) return 'Requerido';
                return null; // o cualquier otra validación
              },
            ),
            const SizedBox(height: 16),
            Boton1(
              label: 'Donde esta tu empresa?',
              color: BotonColor.color2,
              borde: BotonBorde.borde2,
              iconoIzquierdo: Icons.gps_fixed,
              iconoDerecho: Icons.local_taxi,
              onPressed: () async {
                // Navega a la página de ubicación
                Navigator.pushNamed(context, '/ubi-empresa');
              },
            ),

            const SizedBox(height: 80), // deja aire para no chocar con el botón fijo
          ],
        ),
      ),

      // ⬇️ Aquí sigues poniendo tu Boton1 tal cual
      btnFijoAbajo: Boton1(
        label: 'Actulizar Datos',
        color: BotonColor.color1,
        borde: BotonBorde.borde1,
        iconoIzquierdo: Icons.save,
        iconoDerecho: Icons.save,
        onPressed: _actualizarEmpresa,
      ),
    );
  }
}
