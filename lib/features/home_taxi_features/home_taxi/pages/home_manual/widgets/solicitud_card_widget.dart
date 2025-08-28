import 'package:flutter/material.dart';

typedef SolicitudCallback = void Function(String solicitudId);
class SolicitudCard extends StatelessWidget {
  /// Datos que llegan desde otro archivo
  final String solicitudId;       // «9821»
  final double rating;            // 4.8
  final String origin;            // «Av. Arce 1234»
  final String destination;       // «Aeropuerto»
  final String passengerPhone;    // «7952211»
  final double distanceKm;        // 6.2
  final double price;             // 25 (Bs)
  final double recommendedPrice;  // 30 (Bs)

    // Callbacks que llegan del padre 🡇
  final SolicitudCallback onAssign;
  final SolicitudCallback onView;
  final SolicitudCallback onCancel;

  const SolicitudCard({
    Key? key,
    required this.solicitudId,
    required this.rating,
    required this.origin,
    required this.destination,
    required this.passengerPhone,
    required this.distanceKm,
    required this.price,
    required this.recommendedPrice,
    // callbacks
    required this.onAssign,
    required this.onView,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Encabezado: título + calificación
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '🚕 Solicitud #$solicitudId',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.blueGrey[800],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.lightGreen[100],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star,
                        color: Colors.lightGreen[700], size: 16),
                    const SizedBox(width: 4),
                    Text(
                      rating.toStringAsFixed(1),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.lightGreen[800],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Detalles: origen, destino, pasajero
          Text(
            '📍 Origen: $origin',
            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
          ),
          // Distancia del conductor al origen  — sutil y legible
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 4),
            child: Text(
              '↗ a 3 km de ti',
              style: TextStyle(fontSize: 12, color: Colors.blueGrey), // gris-azulado tenue
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '🏁 Destino: $destination',
            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
          ),
          const SizedBox(height: 4),
          Text(
            '📱 Pasajero: $passengerPhone',
            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
          ),

          const SizedBox(height: 12),

          // Distancia + precio actual
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.directions_car,
                      color: Colors.grey[600], size: 18),
                  const SizedBox(width: 6),
                  Text(
                    '${distanceKm.toStringAsFixed(1)} km',
                    style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                  ),
                ],
              ),
              Text(
                '💰 Bs. ${price.toStringAsFixed(0)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.deepPurple[700],
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Precio recomendado
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '💡 Recomendado: Bs. ${recommendedPrice.toStringAsFixed(0)}',
              style: TextStyle(color: Colors.grey[500], fontSize: 13),
            ),
          ),

          const SizedBox(height: 16),

          // Botones de acción
          // Botones de acción
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => onAssign(solicitudId),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 3,
                  ),
                  child: const Text(
                    'Asignar',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => onView(solicitudId),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blueAccent,
                    side: const BorderSide(color: Colors.blueAccent),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Ver', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => onCancel(solicitudId),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(color: Colors.redAccent),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Cancelar', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
