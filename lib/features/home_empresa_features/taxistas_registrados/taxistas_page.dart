// drivers_screen.dart
// Lista de conductores con filtros (Todos / Activos / Revisar / Suspendidos)
// y modal de acciones. Flutter 3 / Dart 3

import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';

//--------------------------------------------------------------------
// 🗂️ Modelo y enum de estados
//--------------------------------------------------------------------
enum DriverStatus { activo, suspendido, revisar }

enum DriverFilter { todos, activos, revisar, suspendidos }

class Driver {
  final String id;
  final String name;
  final String phone;
  final DriverStatus status;
  final String? avatarUrl;

  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.status,
    this.avatarUrl,
  });

  Driver copyWith({DriverStatus? status}) => Driver(
        id: id,
        name: name,
        phone: phone,
        status: status ?? this.status,
        avatarUrl: avatarUrl,
      );
}

//--------------------------------------------------------------------
// 📦 Datos mock para visualizar la UI
//--------------------------------------------------------------------
const List<Driver> _mockDrivers = [
  Driver(
    id: '1',
    name: 'Juan Pérez',
    phone: '70123456',
    status: DriverStatus.activo,
    avatarUrl: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
  Driver(
    id: '2',
    name: 'María Gómez',
    phone: '70987654',
    status: DriverStatus.activo,
    avatarUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
  ),
  Driver(
    id: '3',
    name: 'Carlos Sánchez',
    phone: '70445555',
    status: DriverStatus.suspendido,
    avatarUrl: 'https://randomuser.me/api/portraits/men/41.jpg',
  ),
  Driver(
    id: '4',
    name: 'Ana Torrez',
    phone: '70221122',
    status: DriverStatus.revisar,
    avatarUrl: 'https://randomuser.me/api/portraits/women/30.jpg',
  ),
];

//--------------------------------------------------------------------
// 🖥️ Pantalla principal
//--------------------------------------------------------------------
class TaxistasRegistradosPage extends StatefulWidget {
  final List<Driver>? drivers;
  final VoidCallback? onAddDriver;

  const TaxistasRegistradosPage({super.key, this.drivers, this.onAddDriver});

  @override
  State<TaxistasRegistradosPage> createState() => _TaxistasRegistradosPageState();
}

class _TaxistasRegistradosPageState extends State<TaxistasRegistradosPage> {
  late List<Driver> _list;
  DriverFilter _filter = DriverFilter.todos;

  @override
  void initState() {
    super.initState();
    _list = (widget.drivers == null || widget.drivers!.isEmpty)
        ? List.from(_mockDrivers)
        : List.from(widget.drivers!);
  }

  List<Driver> get _filteredList {
    switch (_filter) {
      case DriverFilter.todos:
        return _list;
      case DriverFilter.activos:
        return _list.where((d) => d.status == DriverStatus.activo).toList();
      case DriverFilter.revisar:
        return _list.where((d) => d.status == DriverStatus.revisar).toList();
      case DriverFilter.suspendidos:
        return _list.where((d) => d.status == DriverStatus.suspendido).toList();
    }
  }

  void _showDriverModal(Driver d) async {
    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _DriverSheet(
        driver: d,
        onSetStatus: (newStatus) {
          setState(() {
            final i = _list.indexWhere((e) => e.id == d.id);
            if (i != -1) _list[i] = d.copyWith(status: newStatus);
          });
        },
        onDelete: () {
          setState(() => _list.removeWhere((e) => e.id == d.id));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar1(
        titleSize: TitleSize.big,
        titulo: 'Conductores',
        leftAction: LeftAction.back,
        iconoIzquierda: Icons.arrow_back,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onAddDriver ?? () => debugPrint('Añadir conductor'),
        tooltip: 'Añadir conductor',
        child: const Icon(Icons.person_add),
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _FilterBar(
            current: _filter,
            onChanged: (f) => setState(() => _filter = f),
          ),
          const Divider(height: 0),
          Expanded(
            child: _filteredList.isEmpty
                ? const Center(child: Text('Sin conductores'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredList.length,
                    separatorBuilder: (_, __) => const Divider(height: 0),
                    itemBuilder: (_, i) {
                      final d = _filteredList[i];
                      return ListTile(
                        leading: _Avatar(url: d.avatarUrl, name: d.name),
                        title: Text(d.name),
                        subtitle: Text(d.phone),
                        trailing: _StatusChip(status: d.status),
                        onTap: () => _showDriverModal(d),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

//--------------------------------------------------------------------
// 🔹 Barra de filtros
//--------------------------------------------------------------------
class _FilterBar extends StatelessWidget {
  final DriverFilter current;
  final void Function(DriverFilter) onChanged;
  const _FilterBar({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
      child: Wrap(
        spacing: 8,
        children: DriverFilter.values.map((f) {
          String label;
          switch (f) {
            case DriverFilter.todos:
              label = 'Todos';
              break;
            case DriverFilter.activos:
              label = 'Activos';
              break;
            case DriverFilter.revisar:
              label = 'Revisar';
              break;
            case DriverFilter.suspendidos:
              label = 'Suspendidos';
              break;
          }
          return ChoiceChip(
            label: Text(label),
            selected: current == f,
            onSelected: (_) => onChanged(f),
          );
        }).toList(),
      ),
    );
  }
}

//--------------------------------------------------------------------
// 🪟 Hoja modal con acciones
//--------------------------------------------------------------------
class _DriverSheet extends StatelessWidget {
  final Driver driver;
  final void Function(DriverStatus newStatus) onSetStatus;
  final VoidCallback onDelete;

  const _DriverSheet({
    required this.driver,
    required this.onSetStatus,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> _buildButtons() {
      switch (driver.status) {
        case DriverStatus.activo:
          return [
            ElevatedButton.icon(
              onPressed: () {
                onSetStatus(DriverStatus.suspendido);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              icon: const Icon(Icons.pause),
              label: const Text('Suspender'),
            ),
          ];
        case DriverStatus.suspendido:
          return [
            ElevatedButton.icon(
              onPressed: () {
                onSetStatus(DriverStatus.activo);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Activar'),
            ),
          ];
        case DriverStatus.revisar:
          return [
            ElevatedButton.icon(
              onPressed: () {
                onSetStatus(DriverStatus.activo);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              icon: const Icon(Icons.check),
              label: const Text('Aprobar'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                onSetStatus(DriverStatus.suspendido);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              icon: const Icon(Icons.block),
              label: const Text('Suspender'),
            ),
          ];
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Avatar(url: driver.avatarUrl, name: driver.name, radius: 40),
          const SizedBox(height: 12),
          Text(driver.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(driver.phone, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 12),
          _StatusChip(status: driver.status),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            children: [
              ..._buildButtons(),
              ElevatedButton.icon(
                onPressed: () {
                  onDelete();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                icon: const Icon(Icons.delete),
                label: const Text('Eliminar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//--------------------------------------------------------------------
// 🔧 Helpers visuales
//--------------------------------------------------------------------
class _Avatar extends StatelessWidget {
  final String? url;
  final String name;
  final double radius;
  const _Avatar({this.url, required this.name, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    if (url != null && url!.isNotEmpty) {
      return CircleAvatar(radius: radius, backgroundImage: NetworkImage(url!));
    }
    return CircleAvatar(radius: radius, child: Text(name.substring(0, 1).toUpperCase()));
  }
}

class _StatusChip extends StatelessWidget {
  final DriverStatus status;
  const _StatusChip({required this.status});

  Color _color() {
    switch (status) {
      case DriverStatus.activo:
        return Colors.green.shade100;
      case DriverStatus.suspendido:
        return Colors.red.shade100;
      case DriverStatus.revisar:
        return Colors.amber.shade100;
    }
  }

  IconData _icon() {
    switch (status) {
      case DriverStatus.activo:
        return Icons.check;
      case DriverStatus.suspendido:
        return Icons.block;
      case DriverStatus.revisar:
        return Icons.hourglass_top;
    }
  }

  String _label() {
    switch (status) {
      case DriverStatus.activo:
        return 'Activo';
      case DriverStatus.suspendido:
        return 'Suspendido';
      case DriverStatus.revisar:
        return 'Revisar';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(_label()),
      avatar: Icon(_icon(), size: 16),
      backgroundColor: _color(),
    );
  }
}
