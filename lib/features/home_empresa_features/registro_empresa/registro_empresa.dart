import 'dart:io';
import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/inputs/input_text.dart';
import 'package:my_app/shared/widgets/inputs/input_number.dart';
import 'package:my_app/shared/widgets/inputs/input_email.dart';
import 'package:my_app/shared/widgets/cajas/subir_foto/subir_foto.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:flutter_modular/flutter_modular.dart';

// Guardar datos de la empresa
import 'controller/controller_datos.dart';
import 'controller/controller_foto.dart';

class RegistroEmpresa extends StatefulWidget {
  const RegistroEmpresa({Key? key}) : super(key: key);

  @override
  State<RegistroEmpresa> createState() => _RegistroEmpresaState();
}

class _RegistroEmpresaState extends State<RegistroEmpresa> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _empresaController = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _numberCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _controller = RegistroEmpresaController(); //Guardar en Firestore
  final _fotoCtrl = FotoEmpresaController(); // maneja la imagen/logo
  File? _logoFile; // guardamos el logo temporalmente

  @override
  void dispose() {
    _empresaController.dispose();
    _nameCtrl.dispose();
    _numberCtrl.dispose();
    _emailCtrl.dispose();
    _controller.saving.dispose(); // libera ValueNotifier
    _fotoCtrl.dispose();          // libera ValueNotifiers de foto
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar1(
        titleSize     : TitleSize.big,
        titulo        : 'Registro Empresa',
        leftAction    : LeftAction.back, // back, custom, menu
        iconoIzquierda: Icons.arrow_back,
        iconoDerecha  : Icons.info_outline,
        onTapDerecha  : () => debugPrint('Ajustes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Subir logo (usa el callback para quedarnos con el File)
              SubirFotoWidget(
                icono: Icons.upload,
                texto: "Subir Logo",
                onPicked: (file) {
                  _logoFile = file; // <- guardamos el File
                },
              ),

              const SizedBox(height: 16),
              
              EmailInput(
                controller: _emailCtrl,
                label: 'Correo',
                suffixIcon: Icons.check_circle, // opcional
                autoValidate: true,        // opcional
              ),
              const SizedBox(height: 16),

              NumberInput(
                controller: _numberCtrl,
                label: 'Teléfono',
                maxDigits: 8,          // máximo 3 cifras
                suffixIcon: Icons.check_circle, // opcional
              ),
              const SizedBox(height: 16),

              TextInput(
                controller: _empresaController,
                label: 'Nombre de la empresa',
                suffixIcon: Icons.check_circle, // opcional
                keyboardType: TextInputType.name, // opcional
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Requerido';
                  return null; // o cualquier otra validación
                },
              ),
              const SizedBox(height: 16),

              TextInput(
                controller: _nameCtrl,
                label: 'Nombre del representante legal',
                suffixIcon: Icons.check_circle, // opcional
                keyboardType: TextInputType.name, // opcional
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Requerido';
                  return null; // o cualquier otra validación
                },
              ),
              const SizedBox(height: 16),
              // ============================== NUEVO ==============================
              const Spacer(),

              // Botón que reacciona al estado de guardado del controller
              ValueListenableBuilder<bool>(
                valueListenable: _controller.saving,
                builder: (context, saving, _) {
                  return Boton1(
                    label: 'Registrarse',
                    color: BotonColor.color1,
                    borde: BotonBorde.borde1,
                    iconoIzquierdo: Icons.person_add,
                    iconoDerecho: Icons.person_add,
                    onPressed: saving ? null : () async {
                      // Bloquea de inmediato para dar feedback instantáneo
                      _controller.saving.value = true;

                      bool ok = false; // <-- NUEVO
                      try {
                        String? logoUrl;

                        // Sube el logo si existe
                        if (_logoFile != null) {
                          logoUrl = await _fotoCtrl.uploadFileForCurrentUser(_logoFile!);
                        }

                        // Guarda y captura el resultado
                        ok = await _controller.registrarEmpresa(
                          formKey: _formKey,
                          emailCtrl: _emailCtrl,
                          numberCtrl: _numberCtrl,
                          empresaCtrl: _empresaController,
                          representanteCtrl: _nameCtrl,
                          context: context,
                          logoUrl: logoUrl,
                        );
                      } catch (e) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error: $e')),
                        );
                      } finally {
                        if (!context.mounted) return;
                        _controller.saving.value = false;

                        // ✅ Sólo si guardó con éxito, navega a HomeEmpresa
                        if (ok) {
                          Modular.to.pushNamed('/empresa');
                        }
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
