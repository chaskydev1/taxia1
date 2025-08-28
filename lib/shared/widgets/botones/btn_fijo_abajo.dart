// import 'package:my_app/shared/widgets/botones/btn_fijo_abajo.dart';
import 'package:flutter/material.dart';

/// Un Scaffold que coloca cualquier [btnFijoAbajo] fijo en la parte inferior,
/// respetando el teclado y el SafeArea.
class ScaffoldConBottom extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget btnFijoAbajo;

  const ScaffoldConBottom({
    super.key,
    this.appBar,
    required this.body,
    required this.btnFijoAbajo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: appBar,
      body: body,
      bottomSheet: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: btnFijoAbajo,
        ),
      ),
    );
  }
}

/* Se usa así:
ScaffoldConBottom(
  appBar: AppBar1(...),
  body: ListView(...),
  btnFijoAbajo: Boton1(
    label: 'Guardar Datos',
    color: BotonColor.color1,
    borde: BotonBorde.borde1,
    iconoIzquierdo: Icons.save,
    iconoDerecho: Icons.save,
    onPressed: () {},
  ),
);
*/
