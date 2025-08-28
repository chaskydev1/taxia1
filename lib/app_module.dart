// import 'package:my_app/app_module.dart';
// import 'package:flutter_modular/flutter_modular.dart';

import 'package:flutter_modular/flutter_modular.dart';

import 'package:my_app/shared/services/auth_service.dart'; // login google
import 'package:my_app/shared/services/phone_auth_service.dart';  // login phone
import 'package:my_app/data/firebase/firebase_auth_service.dart';  // login google
import 'package:my_app/data/firebase/FB_phone_auth_service.dart'; // login phone

import 'features/auth/login_page.dart';
import 'features/auth/auth_phone/phone_login_page.dart';
import 'package:my_app/features/onboarding/onboarding_page.dart';
import 'package:my_app/features/startup_page/startup_page.dart';
import 'package:my_app/features/auth/verify_code/verify_code_page.dart';
import 'package:my_app/features/auth/auth_google/google_login_page.dart';
import 'package:my_app/features/home/home_page.dart';
import 'package:my_app/features/mapa/mapa_page.dart';
import 'package:my_app/features/home_empresa_features/home_empresa/home_empresa_page.dart';
import 'package:my_app/features/home_taxi_features/home_taxi/home_taxista_page.dart';
import 'package:my_app/features/home_empresa_features/pantalla_generica/pantalla_generica.dart';
import 'package:my_app/features/home_empresa_features/tarifas/tarifas.dart';
import 'package:my_app/features/home_empresa_features/datos_empresa/datos_empresa_page.dart';
import 'package:my_app/features/home_empresa_features/taxistas_registrados/taxistas_page.dart';
import 'package:my_app/features/home_empresa_features/documentos/documentos.dart';
import 'package:my_app/features/home_empresa_features/registro_empresa/registro_empresa.dart';
import 'package:my_app/features/home_empresa_features/startup_page/startup_page.dart';
import 'package:my_app/features/home_empresa_features/datos_empresa/page/ubi_empresa.dart';
import 'package:my_app/features/home_empresa_features/billetera/billetera.dart';

// TRAER DOCS
import 'package:my_app/core/services/data/traer_docs/traer_docs.dart';
import 'package:my_app/core/services/data/traer_docs/firebase_traer_docs.dart';
import 'package:my_app/core/services/data/local/local_docs_service.dart';

// RECIBIR DOCS
import 'package:my_app/core/services/data/recibir_docs/recibir_docs.dart';
import 'package:my_app/core/services/data/recibir_docs/firebase_recibir_docs.dart';

// SUBIR DOCS
import 'package:my_app/core/services/data/subir_docs/subir_docs.dart';
import 'package:my_app/core/services/data/subir_docs/firebase_subir_docs.dart';
import 'package:my_app/core/services/data/subir_docs/documentos_writer.dart';

// Obtener usuario actual
import 'package:my_app/shared/services/cuenta_user/cuenta_user.dart';
import 'package:my_app/core/services/doc_store/doc_store_cache.dart'; // para caché local

// Guardar documentos
import 'package:my_app/core/services/doc_store/doc_store.dart';

// Obtiene el campo empresa del UID de users
import 'package:my_app/core/services/user_empresa/empresa.dart';

class AppModule extends Module {
  @override
  void binds(Injector i) {

    // Auth
    i.addSingleton<AuthService>(FirebaseAuthService.new);
    i.addSingleton<PhoneAuthService>(FirebasePhoneAuthService.new);

    // Recibir documentos (Firebase)
    i.addSingleton<DocumentosDataSource>(FirebaseDocumentosDataSource.new);

    // TRAER (solo lectura) — usa tu ruta traer_docs
    i.addSingleton<TraerDocs>(FirebaseTraerDocs.new);
    i.addSingleton<LocalDocsService>(LocalDocsService.new);

    // Subir documentos (Firebase)
    i.addSingleton<SubirDocsDataSource>(FirebaseSubirDocsDataSource.new);

    // Guardar documentos (local cache)
    i.addSingleton<DocStoreCache>(DocStoreCache.new);

    // Servicio para obtener el usuario actual
    i.addSingleton<UserAccountPort>(FirebaseUserAccountAdapter.new);
    i.addSingleton<UserAccountService>(() => UserAccountService(i.get<UserAccountPort>()));

    // Obtiene el campo empresa del UID de users
    i.addSingleton<EmpresaPort>(FirebaseEmpresaAdapter.new);
    i.addSingleton<EmpresaService>(() => EmpresaService(i.get<EmpresaPort>()));

    // === Guardado de documentos (backend actual: Firebase) ===
    i.addSingleton<DocumentSaverPort>(FirebaseDocumentSaverAdapter.new);
    i.addSingleton<DocStoreService>(() => DocStoreService(i.get<DocumentSaverPort>()));

    // Orquestador: usa SubirDocsDataSource por dentro
    i.addSingleton<DocumentosWriter>(
      () => DocumentosWriterImpl(i.get<SubirDocsDataSource>()),
    );
  }

  @override
  void routes(RouteManager r) {
    // Decide a dónde ir onboarding o login 🡆 features/startup_page/startup_page.dart';
    r.child('/', child: (context) => const StartupPage());
    // Ruta raíz va al onboarding 🡆 features/onboarding/onboarding_page.dart';
    r.child('/onboarding', child: (context) => const OnboardingPage());
    // Ruta para el login 🡆 features/auth/login_page.dart';
    r.child('/login', child: (context) => LoginPage());
    // Ruta para el login phone 🡆 features/auth/auth_phone/phone_login_page.dart';
    r.child('/phone-login', child: (_) => const PhoneLoginPage());
    // Ruta para verificar code 🡆 features/auth/verify_code/verify_code_page.dart';
    r.child(
      '/verify-code',
      child: (_) => const VerifyCodePage(),
      transition: TransitionType.noTransition, // fadeIn transicion suave
    );
    // Ruta para login_google 🡆 features/auth/auth_google/google_login_page.dart'
    r.child('/google-login', child: (_) => const GoogleLoginPage());
    // Ruta para home 🡆 features/home/home_page.dart
    r.child('/home', child: (_) => const HomePage());
    // De Home a Mapa 🡆 features/mapa/mapa_page.dart
    r.child('/mapa', child: (_) => const PantallaMapa());
    // De Home a HomeEmpresa 🡆 features/home_empresa/home_empresa.dart
    r.child('/empresa', child: (_) => const HomeEmpresa());
    // De Home a HomeEmpresa 🡆 features/home_empresa/home_empresa.dart
    r.child('/taxista', child: (_) => const HomeTaxista());
    // De Home a InfoEmpresa 🡆 features/home_empresa_features/info_empresa/info_empresa_page.dart
    r.child('/pantalla-generica', child: (_) => const GenericPage());
    r.child('/tarifas', child: (_) => const TariffScreen());
    r.child('/datos-empresa', child: (_) => const DatosEmpresaPage());
    r.child('/taxistas', child: (_) => TaxistasRegistradosPage(drivers: [])); // Inicialmente vacío, se llenará con FutureBuilder
    r.child('/documentos', child: (_) => const DocumentosRespaldo());
    r.child('/registro-empresa', child: (_) => const RegistroEmpresa());
    r.child('/startup-empresa', child: (_) => const StartupEmpresaPage());
    r.child('/ubi-empresa', child: (_) => const UbiEmpresaPage());
    r.child('/billetera', child: (_) => const BilleteraScreen());
  }
}

/* Se usa así:
  onPressed: () {
    Modular.to.pushNamed('/borrar');
  },
*/
