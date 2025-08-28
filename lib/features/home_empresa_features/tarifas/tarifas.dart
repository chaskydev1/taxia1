
import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:my_app/shared/widgets/inputs/input_number.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';
import 'package:my_app/shared/widgets/botones/btn_fijo_abajo.dart';
import 'package:my_app/shared/widgets/overlays/cargando.dart';

import 'package:my_app/core/services/users.UID.empresa.generico/generico_save_nube_local.dart';
import 'package:my_app/core/services/users.UID.empresa.generico/generico_carga_local_nube.dart';
import 'package:my_app/core/services/users.UID.empresa.generico/generico_map_generico.dart';

class TariffScreen extends StatefulWidget {
  const TariffScreen({super.key});

  @override
  State<TariffScreen> createState() => _TariffScreenState();
}

class _TariffScreenState extends State<TariffScreen> {
  static const String sectionName = 'tarifas'; // nombre de la sección. <uid>/empresa/tarifas
  late final Map<String, TextEditingController> _ctrls; // Map genérico para controllers inputs

  late final TextEditingController _baseFareCtrl; // tarifa base (Bs)
  late final TextEditingController _baseKmCtrl;   // km incluidos en la base
  late final TextEditingController _perKmCtrl;    // Bs por km extra
  late final TextEditingController _perMinCtrl;   // Bs por minuto
  late final TextEditingController _nightPctCtrl; // recargo nocturno %

  @override
  void initState() {
    super.initState();
    _baseFareCtrl = TextEditingController();
    _baseKmCtrl   = TextEditingController();
    _perKmCtrl    = TextEditingController();
    _perMinCtrl   = TextEditingController();
    _nightPctCtrl = TextEditingController();

    _ctrls = {
      'baseFare': _baseFareCtrl,
      'baseKm': _baseKmCtrl,
      'perKm': _perKmCtrl,
      'perMinute': _perMinCtrl,
      'nightSurchargePct': _nightPctCtrl,
      // si mañana agregas otro input, lo pones aquí: 'newKey': _newCtrl,
    };

    // Cargar 1ro de local; si no hay, de la nube y rellena inputs:
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      TarifasCargaLocalNubeService.fillControllersPreferLocalElseCloudByKeys(ctrls: _ctrls);
    });
  }

  @override
  void dispose() {
    for (final c in _ctrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _guardar() async {
    // Mostrar overlay
    Cargando.show(context, message: "Actualizando Tarifas...");
    // Cerrar overlay después de 3 segundos
    Future.delayed(const Duration(seconds: 3), () {
      Cargando.hide();
    });
    
    // Construir el mapa desde los inputs
    final tarifas = TarifasMapBuilder.fromControllers(_ctrls);

    Cargando.show(context, message: "Guardando Tarifas...");
    // Guardar 1ro en NUBE y, si OK, también en LOCAL
    final ok = await TarifasSaveNubeLocalService.saveSectionMap(
      sectionName: sectionName, // 'tarifas'
      map: tarifas,
    );

    Cargando.hide();

    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tarifas guardadas ✅')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudieron guardar las tarifas')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldConBottom(
      appBar: AppBar1(
        titleSize: TitleSize.big,
        titulo: 'Tarifas',
        leftAction: LeftAction.back,
        iconoIzquierda: Icons.arrow_back,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            NumberInput(
              controller: _baseFareCtrl,
              label: 'Tarifa base (Bs)',
              prefixIcon: Icons.attach_money,
              maxDigits: 7,
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: _baseKmCtrl,
              label: 'Km incluidos en la base',
              prefixIcon: Icons.straighten,
              maxDigits: 6,
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: _perKmCtrl,
              label: 'Por km extra (Bs)',
              prefixIcon: Icons.route,
              maxDigits: 7,
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: _perMinCtrl,
              label: 'Por minuto (Bs)',
              prefixIcon: Icons.timer,
              maxDigits: 7,
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: _nightPctCtrl,
              label: 'Recargo nocturno (%)',
              prefixIcon: Icons.nightlight_round,
              suffixIcon: Icons.percent,
              maxDigits: 3,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      btnFijoAbajo: Boton1(
        label: 'Actualizar Tarifas',
        color: BotonColor.color1,
        borde: BotonBorde.borde1,
        iconoIzquierdo: Icons.route,
        iconoDerecho: Icons.attach_money,
        onPressed: _guardar,
      ),
    );
  }
}

/* Agregar mas inputs
// 1) Campo
late final TextEditingController _waitingFeeCtrl;

// 2) En initState()
_waitingFeeCtrl = TextEditingController();

// 3) Añádelo al mapa de controllers
_ctrls = {
  'baseFare': _baseFareCtrl,
  'baseKm': _baseKmCtrl,
  'perKm': _perKmCtrl,
  'perMinute': _perMinCtrl,
  'nightSurchargePct': _nightPctCtrl,
  'waitingFee': _waitingFeeCtrl, // <--- NUEVO
};

...

NumberInput(
  controller: _waitingFeeCtrl,
  label: 'Tarifa de espera (Bs)',
  prefixIcon: Icons.hourglass_bottom,
  maxDigits: 7,
),
*/
