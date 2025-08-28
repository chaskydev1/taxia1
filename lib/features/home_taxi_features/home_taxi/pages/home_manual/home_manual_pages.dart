import 'package:flutter/material.dart';
import 'widgets/solicitud_card_widget.dart';

class HomeManualPages extends StatelessWidget {
  const HomeManualPages({super.key, required this.onChangeMode});

  final VoidCallback onChangeMode;

  void _asignar(BuildContext context, String id) {
    showDialog(
      context: context,
      barrierDismissible: false, // Impide que se cierre al tocar afuera.
      builder: (context) => AlertDialog(
        title: const Text('Asignar Chofer'),
        content: SizedBox(
          width: 400,
          // Alto máximo antes de que aparezca la barra de desplazamiento.
          // Puedes ajustar esta cifra o quitarla y dejar que el ListView
          // se adapte automáticamente al contenido del AlertDialog.
          height: 300,
          child: Scrollbar(
            thumbVisibility: true,      // Muestra siempre la barra
            child: ListView(
              shrinkWrap: true,         // Importante dentro de diálogos
              children: [
                // ---- Lista de choferes ----
                ListTile(
                  leading: const CircleAvatar(child: Text('1')),
                  title: const Text('Chofer 1'),
                  subtitle: const Text('Vehículo: ABC123'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Chofer 1 asignado a solicitud $id')),
                    );
                  },
                ),
                // ...más ListTile si lo necesitas
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }


  void _ver(BuildContext context, String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleSolicitudPage(idSolicitud: id),
      ),
    );
  }

  void _cancelar(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Cancelar solicitud'),
        content: Text('¿Seguro que deseas cancelar la solicitud $id?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Solicitud $id cancelada')),
              );
            },
            child: const Text('Sí'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              // EL boton modo auto, no tapa el contenido
              padding: const EdgeInsets.only(bottom: kToolbarHeight + 16),
              children: [
                SolicitudCard(
                  solicitudId: '9823',
                  rating: 4.8,
                  origin: 'Av. Arce 1234',
                  destination: 'Aeropuerto',
                  passengerPhone: '7952211',
                  distanceKm: 6.2,
                  price: 25,
                  recommendedPrice: 30,
                  onAssign: (id) => _asignar(context, id),
                  onView: (id) => _ver(context, id),
                  onCancel: (id) => _cancelar(context, id),
                ),
                SolicitudCard(
                  solicitudId: '9822',
                  rating: 4.8,
                  origin: 'Av. Arce 1234',
                  destination: 'Aeropuerto',
                  passengerPhone: '7952211',
                  distanceKm: 6.2,
                  price: 25,
                  recommendedPrice: 30,
                  onAssign: (id) => _asignar(context, id),
                  onView: (id) => _ver(context, id),
                  onCancel: (id) => _cancelar(context, id),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onChangeMode,       // <-- solo llama al callback
        icon: const Icon(Icons.directions_car),
        label: const Text('Modo Auto'),
      ),
    );
  }
}

class DetalleSolicitudPage extends StatelessWidget {
  const DetalleSolicitudPage({super.key, required this.idSolicitud});

  final String idSolicitud;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalle #$idSolicitud')),
      body: Center(
        child: Text(
          'Aquí iría la información completa de la solicitud $idSolicitud',
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
