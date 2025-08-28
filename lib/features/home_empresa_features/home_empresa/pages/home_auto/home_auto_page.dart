import 'package:flutter/material.dart';


class HomeEmpresaAuto extends StatelessWidget {
  const HomeEmpresaAuto({
    super.key,
    required this.onChangeMode,
  });

  final VoidCallback onChangeMode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Encabezado
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: const [
                Icon(Icons.history, color: Colors.blueAccent, size: 24),
                SizedBox(width: 10),
                Text(
                  'Asignaciones Automáticas',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
            thickness: 0.8,
            indent: 20,
            endIndent: 20,
            color: Colors.grey,
          ),
          // Lista
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, kToolbarHeight + 16),
              children: const [
                _AssignmentCard(
                  assignmentId: '#9819',
                  driverName: 'Chofer 15',
                  destination: 'Av. Los Leones',
                ),
                _AssignmentCard(
                  assignmentId: '#9818',
                  driverName: 'Chofer 03',
                  destination: 'C. Potosí 880',
                ),
                _AssignmentCard(
                  assignmentId: '#9817',
                  driverName: 'Chofer 11',
                  destination: 'Av. Arce 1234',
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onChangeMode,
        icon: const Icon(Icons.handyman),
        label: const Text('Modo Manual'),
      ),
    );
  }
}

// Widget personalizado para cada tarjeta de asignación
class _AssignmentCard extends StatelessWidget {
  final String assignmentId;
  final String driverName;
  final String destination;

  const _AssignmentCard({
    required this.assignmentId,
    required this.driverName,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0), // Márgenes entre tarjetas
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12), // Bordes redondeados
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // Sombra más sutil
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.directions_car_filled, color: Colors.deepPurple, size: 30), // Ícono más prominente
          const SizedBox(width: 15),
          Expanded( // Permite que el texto ocupe el espacio restante
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$assignmentId  •  $driverName', // Unimos ID y chofer
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blueGrey[700],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '➜ $destination',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 18), // Indicador de navegación
        ],
      ),
    );
  }
}