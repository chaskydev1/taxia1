import 'package:flutter/material.dart';

class ModalPantallaCompleta extends StatefulWidget {
  final String focoInicial; // 'A' o 'B'

  const ModalPantallaCompleta({super.key, required this.focoInicial});

  @override
  State<ModalPantallaCompleta> createState() => _ModalPantallaCompletaState();
}

class _ModalPantallaCompletaState extends State<ModalPantallaCompleta> {
  final FocusNode _focusNodePuntoA = FocusNode();
  final FocusNode _focusNodePuntoB = FocusNode();
  bool _mostrarBotonMapa = false;

  @override
  void initState() {
    super.initState();

    // Enfocar automáticamente el input correcto
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.focoInicial == 'A') {
        _focusNodePuntoA.requestFocus();
      } else {
        _focusNodePuntoB.requestFocus();
      }
    });

    _focusNodePuntoA.addListener(() {
      setState(() {
        _mostrarBotonMapa = _focusNodePuntoA.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNodePuntoA.dispose();
    _focusNodePuntoB.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: height,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '¿A dónde y por cuánto?',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Punto A con botón "Mapa"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  focusNode: _focusNodePuntoA,
                  decoration: InputDecoration(
                    labelText: 'Punto A',
                    border: const OutlineInputBorder(),
                    prefixIcon: Container(
                      margin: const EdgeInsets.all(13),
                      width: 2,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.blue, width: 7),
                      ),
                    ),
                    suffixIcon: _mostrarBotonMapa
                        ? TextButton(
                            onPressed: () {
                              print("📍 Abrir mapa");
                            },
                            child: const Text("Mapa"),
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Punto B
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  focusNode: _focusNodePuntoB,
                  decoration: InputDecoration(
                    labelText: 'Punto B',
                    border: const OutlineInputBorder(),
                    prefixIcon: Container(
                      margin: const EdgeInsets.all(13),
                      width: 2,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green, width: 7),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
