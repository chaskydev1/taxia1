import 'dart:async';
import 'package:flutter/material.dart';

class BannerPublicidad extends StatefulWidget {
  /// Lista de rutas (URL o assets)
  final List<String> imagenes;

  /// ¿Avanza solo?  Se controla desde fuera.
  final bool autoPlay;

  /// Intervalo entre cambios automáticos
  final Duration intervalo;

  const BannerPublicidad({
    super.key,
    required this.imagenes,
    this.autoPlay = true,
    this.intervalo = const Duration(seconds: 5),
  }) : assert(imagenes.length > 0, 'Debes proveer al menos 1 banner');

  @override
  State<BannerPublicidad> createState() => _BannerPublicidadState();
}

class _BannerPublicidadState extends State<BannerPublicidad> {
  late final PageController _pageController;
  late int _paginaActual;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final inicio = widget.imagenes.length * 1000;
    _pageController = PageController(initialPage: inicio);
    _paginaActual = inicio % widget.imagenes.length;
    _configurarAutoPlay();
  }

  @override
  void didUpdateWidget(covariant BannerPublicidad oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si cambia la bandera autoPlay reiniciamos el temporizador.
    if (oldWidget.autoPlay != widget.autoPlay ||
        oldWidget.intervalo != widget.intervalo) {
      _configurarAutoPlay();
    }
  }

  void _configurarAutoPlay() {
    _timer?.cancel();
    if (widget.autoPlay) {
      _timer = Timer.periodic(widget.intervalo, (_) {
        if (!mounted) return;
        _pageController.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildImagen(String ruta) {
    final esUrl = ruta.startsWith('http');
    return esUrl
        ? Image.network(ruta, fit: BoxFit.cover)
        : Image.asset(ruta, fit: BoxFit.cover);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Carrusel infinito
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) =>
                  setState(() => _paginaActual = i % widget.imagenes.length),
              itemBuilder: (_, i) =>
                  _buildImagen(widget.imagenes[i % widget.imagenes.length]),
            ),
          ),

          // Puntitos indicadores
          Positioned(
            top: 6,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(widget.imagenes.length, (i) {
                final activo = _paginaActual == i;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: activo ? 10 : 8,
                  height: activo ? 10 : 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        activo ? Colors.white : Colors.white.withOpacity(0.45),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}


/*Ejemplo de uso:
BannerPublicidad(
  imagenes: [
    'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1080',
    'assets/images/onboarding_bg.jpg',
    'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?w=1080',
    'assets/images/onboarding_bg.jpg',
  ],
  autoPlay: true,                     // ← deslizamiento automático
  intervalo: Duration(seconds: 5),    // ← tiempo de deslizamiento
),

Nota importante:
flutter:
  assets:
    - assets/images/onboarding_bg.jpg
    # agrega los demás…
Asegúrate de que las imágenes estén en pubspec.yaml.
Si son URLs, no es necesario.
*/
/* Recomendaciones para banners:
Relación de aspecto	≈ 3 : 1
Tamaño ideal	1080 × 360 px
Tamaño mínimo	720 × 240 px
Formato	JPG o PNG, ≤ 1 MB
*/
