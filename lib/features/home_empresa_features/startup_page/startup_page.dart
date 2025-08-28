// lib/features/home_empresa_features/startup_page/startup_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

// Genérico (UID)
import 'package:my_app/shared/services/cuenta_user/cuenta_user.dart';

// Negocio (empresa) — usa puerto/servicio, NO Firestore aquí
import 'package:my_app/core/services/user_empresa/empresa.dart';

class StartupEmpresaPage extends StatefulWidget {
  const StartupEmpresaPage({super.key});

  @override
  State<StartupEmpresaPage> createState() => _StartupEmpresaPageState();
}

class _StartupEmpresaPageState extends State<StartupEmpresaPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _decidirRuta());
  }

  Future<void> _decidirRuta() async {
    try {
      // 1) UID desde el servicio genérico
      final accountSvc = Modular.get<UserAccountService>();
      final acc = await accountSvc.current();

      if (!mounted) return;
      if (acc == null || acc.uid.isEmpty) {
        Modular.to.navigate('/registro-empresa');
        return;
      }

      // 2) Chequear “empresa” desde el servicio de negocio (sin SDKs aquí)
      final empresaSvc = Modular.get<EmpresaService>();
      final existe = await empresaSvc.hasEmpresa(acc.uid); // <-- ajusta si tu método se llama distinto

      if (!mounted) return;
      Modular.to.navigate(existe ? '/empresa' : '/registro-empresa');
    } catch (_) {
      if (!mounted) return;
      Modular.to.navigate('/registro-empresa');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
