// /home/mike/Trabajos/radiotaxi/chasky_taxi/lib/features/home_empresa_features/registro_empresa/controller_foto.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/shared/services/cuenta_user/cuenta_user.dart';

/// Controlador responsable de:
/// ---------------------------------------------------------------------------
/// 1) Seleccionar una imagen (logo) con ImagePicker.
/// 2) Subir el logo a Firebase Storage, exponiendo progreso de subida.
/// 3) Obtener la URL de descarga para guardar en Firestore.
/// 4) (Opcional) Borrar un logo dado su URL.
///
/// Uso típico desde la UI:
///   final fotoCtrl = FotoEmpresaController();
///   await fotoCtrl.pickLogo(); // abre galería (o pickLogo(source: ImageSource.camera))
///   final logoUrl = await fotoCtrl.uploadSelectedForCurrentUser(); // sube y devuelve URL
///   // luego pasas logoUrl a tu RegistroEmpresaController.registrarEmpresa(..., logoUrl: logoUrl)
class FotoEmpresaController {
  final ImagePicker _picker = ImagePicker();

  /// Estado: ¿estoy seleccionando una imagen?
  final ValueNotifier<bool> picking = ValueNotifier(false);

  /// Estado: progreso de subida [0.0 - 1.0]
  final ValueNotifier<double> progress = ValueNotifier(0.0);

  /// Último archivo seleccionado (sin subir todavía).
  XFile? _selected;
  XFile? get selected => _selected;

  /// Limpia selección y progreso.
  void clear() {
    _selected = null;
    progress.value = 0.0;
  }
  
  Future<String> uploadFileForCurrentUser(File file) async {
    final uid = await _getUid();
    if (uid == null) {
      throw Exception('No hay usuario autenticado.');
    }

    final String name = file.path.split('/').last;
    final String ext = _guessExt(name);
    final String contentType = ext == 'png' ? 'image/png' : 'image/jpeg';

    final String path =
        'users/$uid/empresa/logo_${DateTime.now().millisecondsSinceEpoch}.$ext';

    final ref = FirebaseStorage.instance.ref().child(path);

    final Uint8List bytes = await file.readAsBytes();
    progress.value = 0.0;

    final uploadTask = ref.putData(
      bytes,
      SettableMetadata(contentType: contentType),
    );

    uploadTask.snapshotEvents.listen((snap) {
      final total = snap.totalBytes;
      final done = snap.bytesTransferred;
      if (total > 0) progress.value = done / total;
    });

    await uploadTask;
    return await ref.getDownloadURL();
  }

  /// Selecciona una imagen (por defecto desde galería).
  /// imageQuality (0-100) comprime en el propio picker (JPEG).
  Future<XFile?> pickLogo({
    ImageSource source = ImageSource.gallery,
    int imageQuality = 85,
  }) async {
    picking.value = true;
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: imageQuality,
      );
      _selected = file;
      return file;
    } finally {
      picking.value = false;
    }
  }

  /// Sube el último archivo seleccionado para el usuario autenticado y devuelve la URL.
  /// Lanza excepción si no hay selección o no hay usuario.
  Future<String> uploadSelectedForCurrentUser() async {
    if (_selected == null) {
      throw Exception('No hay logo seleccionado.');
    }
    final uid = await _getUid();
    if (uid == null) {
      throw Exception('No hay usuario autenticado.');
    }
    return upload(uid: uid, file: _selected!);
  }

  /// Sube un archivo específico para un uid concreto. Devuelve la URL.
  Future<String> upload({required String uid, required XFile file}) async {
    final String ext = _guessExt(file.name);
    final String contentType = ext == 'png' ? 'image/png' : 'image/jpeg';

    final String path =
        'users/$uid/empresa/logo_${DateTime.now().millisecondsSinceEpoch}.$ext';

    final ref = FirebaseStorage.instance.ref().child(path);

    final Uint8List bytes = await file.readAsBytes();
    progress.value = 0.0;

    final uploadTask = ref.putData(
      bytes,
      SettableMetadata(contentType: contentType),
    );

    // Actualiza el progreso con los eventos del snapshot
    uploadTask.snapshotEvents.listen((TaskSnapshot snap) {
      final total = snap.totalBytes;
      final done = snap.bytesTransferred;
      if (total > 0) {
        progress.value = done / total;
      }
    });

    await uploadTask; // espera a que termine
    final url = await ref.getDownloadURL();
    return url;
  }

  /// Borra un archivo existente por su URL pública (opcional).
  Future<void> deleteByUrl(String downloadUrl) async {
    final ref = FirebaseStorage.instance.refFromURL(downloadUrl);
    await ref.delete();
  }

  /// Obtiene el UID del usuario autenticado.
  Future<String?> _getUid() async {
    try {
      final accountSvc = Modular.get<UserAccountService>();
      final acc = await accountSvc.current();
      return acc?.uid;
    } catch (_) {
      return FirebaseAuth.instance.currentUser?.uid;
    }
  }

  /// Determina extensión segura para el nombre del archivo.
  String _guessExt(String filename) {
    final parts = filename.split('.');
    if (parts.length < 2) return 'jpg';
    final ext = parts.last.toLowerCase();
    switch (ext) {
      case 'png':
        return 'png';
      case 'jpg':
      case 'jpeg':
        return 'jpg';
      default:
        return 'jpg';
    }
  }

  void dispose() {
    picking.dispose();
    progress.dispose();
  }
}
