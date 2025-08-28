// /home/mike/Trabajos/radiotaxi/chasky_taxi/lib/features/home_empresa_features/registro_empresa/controller_registro_empresa.dart

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/shared/services/cuenta_user/cuenta_user.dart';

/// Controlador para el registro de empresa.
/// ---------------------------------------------------------------------------
/// - Encapsula la lógica que antes estaba en el StatefulWidget:
///   validación del formulario, obtención del uid del usuario y guardado en
///   Firebase/Firestore.
///
/// - Exposición de estado de carga mediante [ValueNotifier<bool> saving] para
///   que la UI pueda habilitar/deshabilitar el botón y mostrar feedback.
///
/// - Método público [registrarEmpresa] que:
///   1) Valida el formulario.
///   2) Obtiene el uid del usuario autenticado (vía UserAccountService; si
///      falla, usa FirebaseAuth como fallback).
///   3) Construye el payload con email, teléfono, nombre de la empresa,
///      representante legal y timestamps.
///   4) Guarda los datos en Firestore **dentro del documento del usuario**
///      (campo anidado `empresa`) con `merge: true` para no pisar otros campos.
///      Opcionalmente, si `saveAsSubdoc` es `true`, guarda como subdocumento
///      en `users/{uid}/empresa/perfil`.
///   5) Muestra un SnackBar de éxito o error.
///   6) Navega a una ruta opcional si se provee `navigateTo`.
///
/// Uso típico desde la UI:
///   final ctrl = RegistroEmpresaController();
///   await ctrl.registrarEmpresa(
///     formKey: _formKey,
///     emailCtrl: _emailCtrl,
///     numberCtrl: _numberCtrl,
///     empresaCtrl: _empresaController,
///     representanteCtrl: _nameCtrl,
///     context: context,
///     // navigateTo: '/home-empresa', // opcional
///   );
class RegistroEmpresaController {
  /// Estado de guardado para enlazar con la UI (ej. ValueListenableBuilder).
  final ValueNotifier<bool> saving = ValueNotifier(false);

  /// Obtiene el UID del usuario autenticado.
  /// - Intenta vía UserAccountService (inyectado con Modular).
  /// - Si falla por cualquier motivo, usa FirebaseAuth como reserva.
  Future<String?> _getUid() async {
    try {
      final accountSvc = Modular.get<UserAccountService>();
      final acc = await accountSvc.current(); // método existente en tu servicio
      return acc?.uid;
    } catch (_) {
      // Fallback directo a FirebaseAuth
      return FirebaseAuth.instance.currentUser?.uid;
    }
  }

  /// Registra/actualiza los datos de la empresa del usuario en Firestore.
  ///
  /// [formKey]         -> FormKey para validar el formulario.
  /// [emailCtrl]       -> Controller del correo.
  /// [numberCtrl]      -> Controller del teléfono.
  /// [empresaCtrl]     -> Controller del nombre de la empresa.
  /// [representanteCtrl]-> Controller del representante legal.
  /// [context]         -> BuildContext para mostrar SnackBars y navegar.
  /// [saveAsSubdoc]    -> Si true, guarda en subcolección `empresa/perfil`.
  /// [navigateTo]      -> Ruta opcional para navegar al finalizar.
  Future<bool> registrarEmpresa({
    required GlobalKey<FormState> formKey,
    required TextEditingController emailCtrl,
    required TextEditingController numberCtrl,
    required TextEditingController empresaCtrl,
    required TextEditingController representanteCtrl,
    required BuildContext context,
    String? logoUrl,
    bool saveAsSubdoc = false,
  }) async {
    final form = formKey.currentState;
    if (form == null || !form.validate()) return false;

    saving.value = true;
    var ok = false;

    try {
      final uid = await _getUid();
      if (uid == null) throw Exception('No hay usuario autenticado.');

      final data = {
        'email'         : emailCtrl.text.trim(),
        'telefono'      : numberCtrl.text.trim(),
        'nombreEmpresa' : empresaCtrl.text.trim(),
        'representante' : representanteCtrl.text.trim(),
        if (logoUrl != null && logoUrl.isNotEmpty) 'logoUrl': logoUrl,
        'updatedAt'     : FieldValue.serverTimestamp(),
        'createdAt'     : FieldValue.serverTimestamp(),
      };

      final userDoc = FirebaseFirestore.instance.collection('users').doc(uid);
      if (saveAsSubdoc) {
        await userDoc.collection('empresa').doc('perfil').set(data, SetOptions(merge: true));
      } else {
        await userDoc.set({'empresa': data}, SetOptions(merge: true));
      }

      ok = true;
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Empresa registrada ✔')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al registrar: $e')),
        );
      }
      ok = false;
    } finally {
      saving.value = false;
    }

    return ok;
  }
}