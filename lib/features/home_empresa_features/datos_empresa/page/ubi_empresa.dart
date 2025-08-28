// lib/features/home_empresa_features/datos_empresa/page/ubi_empresa.dart
import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:my_app/shared/widgets/inputs/input_text.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';

class UbiEmpresaPage extends StatefulWidget {
  const UbiEmpresaPage({super.key});

  @override
  State<UbiEmpresaPage> createState() => _UbiEmpresaPageState();
}

class _UbiEmpresaPageState extends State<UbiEmpresaPage> {
  final List<_Sucursal> _sucursales = [];
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar1(
        titleSize: TitleSize.big,
        titulo: 'Dirección de la Empresa',
        leftAction: LeftAction.back,
        iconoIzquierda: Icons.arrow_back,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ===== MAPA (mock) =====
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _MockMap(
                sucursales: _sucursales,
                selectedId: _selectedId,
                onTapAdd: (dx, dy) {
                  final s = _Sucursal(
                    id: UniqueKey().toString(),
                    nombre: 'Sucursal ${_sucursales.length + 1}',
                    direccion: '',
                    dx: dx,
                    dy: dy,
                    principal: _sucursales.isEmpty, // la 1era es principal
                  );
                  setState(() {
                    _sucursales.add(s);
                    _selectedId = s.id;
                  });
                },
                onDragMove: (id, dx, dy) {
                  final i = _sucursales.indexWhere((e) => e.id == id);
                  if (i != -1) {
                    setState(() {
                      _sucursales[i] = _sucursales[i].copyWith(dx: dx, dy: dy);
                    });
                  }
                },
                onSelect: (id) => setState(() => _selectedId = id),
                onDeselect: () => setState(() => _selectedId = null),
              ),
            ),

            // ===== LISTA DE SUCURSALES =====
            Expanded(
              child: _sucursales.isEmpty
                  ? _EmptyState(
                      onAddHint:
                          'Toca el mapa para agregar tu primera sucursal.',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      itemCount: _sucursales.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final s = _sucursales[i];
                        return _SucursalCard(
                          sucursal: s,
                          selected: s.id == _selectedId,
                          onTap: () => setState(() => _selectedId = s.id),
                          onSetPrincipal: () {
                            setState(() {
                              for (final e in _sucursales) {
                                e.principal = (e.id == s.id);
                              }
                            });
                          },
                          onEdit: () => _editarSucursal(s),
                          onDelete: () => _eliminarSucursal(s),
                        );
                      },
                    ),
            ),

            // ===== ACCIÓN INFERIOR =====
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Boton1(
                label: 'Confirmar selección',
                iconoIzquierdo: Icons.check_circle,
                iconoDerecho: Icons.check_circle,
                onPressed: () {
                  // Aquí podrías devolver datos al caller: Navigator.pop(context, _sucursales);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Selección confirmada')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editarSucursal(_Sucursal s) async {
    final nombreCtrl    = TextEditingController(text: s.nombre);
    final direccionCtrl = TextEditingController(text: s.direccion);

    final edited = await showModalBottomSheet<_Sucursal>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16, right: 16, top: 16,
            bottom: 16 + MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 4, width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Editar sucursal', style: Theme.of(ctx).textTheme.titleMedium),
                const SizedBox(height: 16),
                TextInput(
                  controller: nombreCtrl,
                  label: 'Nombre',
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 12),
                TextInput(
                  controller: direccionCtrl,
                  label: 'Dirección',
                  keyboardType: TextInputType.streetAddress,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Cancelar'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: const Text('Guardar'),
                        onPressed: () {
                          Navigator.pop(
                            ctx,
                            s.copyWith(
                              nombre: nombreCtrl.text.trim(),
                              direccion: direccionCtrl.text.trim(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (edited != null) {
      setState(() {
        final i = _sucursales.indexWhere((e) => e.id == s.id);
        if (i != -1) _sucursales[i] = edited;
      });
    }
  }

  Future<void> _eliminarSucursal(_Sucursal s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar sucursal'),
        content: Text('¿Eliminar "${s.nombre}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (ok == true) {
      setState(() {
        final eraPrincipal = s.principal;
        _sucursales.removeWhere((e) => e.id == s.id);
        if (eraPrincipal && _sucursales.isNotEmpty) {
          _sucursales.first.principal = true;
        }
        if (_selectedId == s.id) _selectedId = null;
      });
    }
  }
}

/* ===========================
   MODELOS UI (solo en memoria)
   =========================== */
class _Sucursal {
  final String id;
  String nombre;
  String direccion;
  double dx; // 0..1 posición X en el mapa mock
  double dy; // 0..1 posición Y en el mapa mock
  bool principal;

  _Sucursal({
    required this.id,
    required this.nombre,
    required this.direccion,
    required this.dx,
    required this.dy,
    this.principal = false,
  });

  _Sucursal copyWith({
    String? nombre,
    String? direccion,
    double? dx,
    double? dy,
    bool? principal,
  }) {
    return _Sucursal(
      id: id,
      nombre: nombre ?? this.nombre,
      direccion: direccion ?? this.direccion,
      dx: dx ?? this.dx,
      dy: dy ?? this.dy,
      principal: principal ?? this.principal,
    );
  }
}

/* ===========================
   WIDGET: MAPA MOCK INTERACTIVO
   =========================== */
class _MockMap extends StatefulWidget {
  final List<_Sucursal> sucursales;
  final String? selectedId;
  final void Function(double dx, double dy) onTapAdd;
  final void Function(String id, double dx, double dy) onDragMove;
  final void Function(String id) onSelect;
  final VoidCallback onDeselect;

  const _MockMap({
    required this.sucursales,
    required this.selectedId,
    required this.onTapAdd,
    required this.onDragMove,
    required this.onSelect,
    required this.onDeselect,
  });

  @override
  State<_MockMap> createState() => _MockMapState();
}

class _MockMapState extends State<_MockMap> {
  final _mapKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Fondo con grilla (se ve como mapa "de mentira")
            CustomPaint(
              size: Size.infinite,
              painter: _GridPainter(),
            ),
            // Capa de interacción
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (details) {
                final box = _mapKey.currentContext?.findRenderObject() as RenderBox?;
                if (box == null) return;
                final size = box.size;
                final local = details.localPosition;
                final dx = (local.dx / size.width).clamp(0.0, 1.0);
                final dy = (local.dy / size.height).clamp(0.0, 1.0);
                widget.onTapAdd(dx, dy);
              },
              child: Container(key: _mapKey), // capa "tappable"
            ),
            // PINS
            LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;

                return Stack(
                  children: widget.sucursales.map((s) {
                    final left = (s.dx * w) - 16; // centrar icono
                    final top  = (s.dy * h) - 32;

                    return Positioned(
                      left: left.clamp(0.0, w - 32),
                      top: top.clamp(0.0, h - 32),
                      child: _DraggablePin(
                        selected: s.id == widget.selectedId,
                        principal: s.principal,
                        onTap: () => widget.onSelect(s.id),
                        onPanUpdate: (delta) {
                          // mover según delta en px → normalizar a 0..1
                          final newDx = ((s.dx * w) + delta.dx) / w;
                          final newDy = ((s.dy * h) + delta.dy) / h;
                          widget.onDragMove(
                            s.id,
                            newDx.clamp(0.0, 1.0),
                            newDy.clamp(0.0, 1.0),
                          );
                        },
                      ),
                    );
                  }).toList(),
                );
              },
            ),

            // Encabezado sobre el mapa
            Positioned(
              left: 12,
              top: 12,
              right: 12,
              child: _MapHeader(
                selectedText: _selectedText(),
                onClearSelection: widget.onDeselect,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _selectedText() {
    final id = widget.selectedId;
    if (id == null) return 'Toca el mapa para agregar sucursales. Arrastra un pin para moverlo.';
    final s = widget.sucursales.firstWhere((e) => e.id == id, orElse: () => _Sucursal(
      id: '_',
      nombre: 'Sucursal',
      direccion: '',
      dx: 0, dy: 0,
    ));
    return '${s.nombre}${s.principal ? " (Principal)" : ""}';
  }
}

/* ===========================
   PIN ARRASTRABLE
   =========================== */
class _DraggablePin extends StatefulWidget {
  final bool selected;
  final bool principal;
  final void Function(Offset delta) onPanUpdate;
  final VoidCallback onTap;

  const _DraggablePin({
    required this.selected,
    required this.principal,
    required this.onPanUpdate,
    required this.onTap,
  });

  @override
  State<_DraggablePin> createState() => _DraggablePinState();
}

class _DraggablePinState extends State<_DraggablePin> {
  @override
  Widget build(BuildContext context) {
    final color = widget.principal
        ? Colors.green
        : (widget.selected ? Colors.blue : Colors.red);

    return GestureDetector(
      onTap: widget.onTap,
      onPanUpdate: (d) => widget.onPanUpdate(d.delta),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on, size: 32, color: color),
          if (widget.principal)
            const Icon(Icons.star, size: 14, color: Colors.green),
        ],
      ),
    );
  }
}

/* ===========================
   ENCABEZADO ENCIMA DEL MAPA
   =========================== */
class _MapHeader extends StatelessWidget {
  final String selectedText;
  final VoidCallback onClearSelection;

  const _MapHeader({
    required this.selectedText,
    required this.onClearSelection,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(0.35),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            const Icon(Icons.map, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                selectedText,
                style: const TextStyle(color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            TextButton(
              onPressed: onClearSelection,
              child: const Text('Limpiar', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

/* ===========================
   CARD DE SUCURSAL
   =========================== */
class _SucursalCard extends StatelessWidget {
  final _Sucursal sucursal;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onSetPrincipal;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SucursalCard({
    required this.sucursal,
    required this.selected,
    required this.onTap,
    required this.onSetPrincipal,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final border = Border.all(color: selected ? Colors.blue : Colors.grey.shade300);

    return Material(
      color: Colors.white,
      elevation: selected ? 2 : 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(
                sucursal.principal ? Icons.radio_button_checked : Icons.radio_button_off,
                color: sucursal.principal ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Expanded(
                        child: Text(
                          sucursal.nombre,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (sucursal.principal)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.green.shade300),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.star, size: 14, color: Colors.green),
                              SizedBox(width: 4),
                              Text('PRINCIPAL', style: TextStyle(fontSize: 12, color: Colors.green)),
                            ],
                          ),
                        ),
                    ]),
                    if (sucursal.direccion.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(sucursal.direccion, style: TextStyle(color: Colors.grey.shade700)),
                    ],
                  ],
                ),
              ),
              IconButton(tooltip: 'Principal', icon: const Icon(Icons.star), onPressed: onSetPrincipal),
              IconButton(tooltip: 'Editar', icon: const Icon(Icons.edit), onPressed: onEdit),
              IconButton(tooltip: 'Eliminar', icon: const Icon(Icons.delete_outline), onPressed: onDelete),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===========================
   EMPTY STATE
   =========================== */
class _EmptyState extends StatelessWidget {
  final String onAddHint;
  const _EmptyState({required this.onAddHint});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.store_mall_directory, size: 64, color: Colors.grey),
            const SizedBox(height: 12),
            Text('Aún no tienes sucursales', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(onAddHint, style: TextStyle(color: Colors.grey.shade700), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

/* ===========================
   PINTOR DE GRILLA (fondo)
   =========================== */
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFEFF3F6);
    canvas.drawRect(Offset.zero & size, bg);

    final grid = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 1;

    const step = 32.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = const Color(0xFF94A3B8);
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.shortestSide * 0.18, ring);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
