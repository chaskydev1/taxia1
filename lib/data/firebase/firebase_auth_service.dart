library auth_service;//🡆 para comentarios
/// Usando clase abstracta AuthService de core/services/auth_service.dart'
/// Si desea cambiar de proveedor (ej. de firebase a Supabase), solo modifique este archivo.
/// Se debe respetar la interfaz AuthService con sus métodos: 
/// - signInWithGoogle()
/// - signOut()
/// - onAuthStateChanged

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_app/shared/services/auth_service.dart';

/// Cuando alguien entra con Google, la clase le permite seleccionar su cuenta.
class FirebaseAuthService implements AuthService {
  // Instancia singleton de FirebaseAuth para manejo de autenticación Firebase.
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Podemos acceder al email y perfil basico del usuario
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  /// Método para iniciar sesión con Google
  @override
  Future<void> signInWithGoogle() async {
    // UI cuentas de google, el ususario puede escoger su cuenta
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    // Si el usuario cancela, será null
    if (googleUser == null) {
      print('❌ Inicio de sesión cancelado por el usuario.');
      return;
    }

    // 🔍 Mostrar datos básicos del usuario de Google
    print('✅ Usuario seleccionado:');
    print('👤 Nombre: ${googleUser.displayName}');
    print('📧 Email: ${googleUser.email}');
    print('🆔 ID: ${googleUser.id}');
    print('🖼️ Foto URL: ${googleUser.photoUrl}');

    // Obtenemos tokens de autenticación de Google (idToken y accessToken).
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // 🔍 Mostrar tokens en consola
    print('🟢 accessToken: ${googleAuth.accessToken}');
    print('🟢 idToken: ${googleAuth.idToken}');

    // Creamos las credenciales para Firebase a partir de esos tokens.
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // 🔍 Mostrar credenciales
    print('🟢 Firebase credential: $credential');

    // Usamos Firebase para iniciar sesión con las credenciales obtenidas.
    await _auth.signInWithCredential(credential);
  }

  /// Método para cerrar sesión, desconectando Google y Firebase.
  @override
  Future<void> signOut() async {
    // Cierra sesión en Google.
    await _googleSignIn.signOut();

    // Cierra sesión en Firebase.
    await _auth.signOut();
  }

  /// Stream avisa cuando el usuario inicia o cierra sesion
  @override
  Stream<UserAuth?> get onAuthStateChanged => _auth.authStateChanges().map(
        (user) => user == null
            ? null // Si no hay usuario logueado, emite null.
            : UserAuth(
                uid: user.uid,
                email: user.email,
                displayName: user.displayName,
              ),
      );

  // data/firebase/firebase_auth_service.dart
  @override
  UserAuth? get currentUser {
    final u = FirebaseAuth.instance.currentUser;
    return u == null ? null : UserAuth(
      uid: u.uid,
      email: u.email,
      displayName: u.displayName,
    );
  }
}
