import 'package:flutter/material.dart';

class HomeTaxiPending extends StatelessWidget {
  const HomeTaxiPending({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); // Accede al tema actual para colores y estilos consistentes.

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tarjeta de estado "Pendiente de aprobación"
          Card(
            color: Colors.amber.shade100, // Color de fondo claro y amigable
            margin: const EdgeInsets.only(bottom: 24), // Espaciado inferior para separar secciones
            child: Padding(
              padding: const EdgeInsets.all(12.0), // Padding interno para el contenido de la tarjeta
              child: Row(
                children: [
                  Icon(
                    Icons.info,
                    color: theme.colorScheme.onSurface, // Color del icono según el tema
                  ),
                  const SizedBox(width: 12), // Espacio entre el icono y el texto
                  Text(
                    '⚠️ Pendiente de aprobación',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface, // Estilo de texto del tema con color adaptable
                      fontWeight: FontWeight.bold, // Texto en negrita para destacar
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Título de la sección "Checklist"
          Text(
            'Checklist',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold, // Título en negrita para jerarquía
              color: theme.colorScheme.onSurface, // Color de texto según el tema
            ),
          ),
          const SizedBox(height: 16), // Espacio después del título

          // Elementos del checklist
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green.shade600), // Icono de completado, verde más oscuro
            title: Text(
              'Datos básicos completados',
              style: theme.textTheme.bodyLarge, // Estilo de texto grande para los elementos principales
            ),
            minLeadingWidth: 20, // Ajusta el ancho mínimo del leading para alinear iconos
          ),
          ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green.shade600), // Icono de completado
            title: Text(
              'Logo subido',
              style: theme.textTheme.bodyLarge,
            ),
            minLeadingWidth: 20,
          ),
          ListTile(
            leading: Icon(
              Icons.radio_button_unchecked,
              color: theme.colorScheme.primary, // Usa el color primario para elementos pendientes que tienen sub-elementos
            ),
            title: Text(
              'Documentos validados',
              style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500), // Ligeramente más negrita
            ),
            minLeadingWidth: 20,
          ),

          // Sub-elementos de "Documentos validados" con indentación
          Padding(
            padding: const EdgeInsets.only(left: 40), // Mayor indentación para los sub-elementos
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.radio_button_unchecked, color: Colors.grey.shade600), // Icono de pendiente, gris más oscuro
                  title: Text(
                    'Licencia de funcionamiento',
                    style: theme.textTheme.bodyMedium, // Estilo de texto medio
                  ),
                  minLeadingWidth: 20,
                ),
                ListTile(
                  leading: Icon(Icons.radio_button_unchecked, color: Colors.grey.shade600),
                  title: Text(
                    'NIT',
                    style: theme.textTheme.bodyMedium,
                  ),
                  minLeadingWidth: 20,
                ),
                ListTile(
                  leading: Icon(Icons.radio_button_unchecked, color: Colors.grey.shade600),
                  title: Text(
                    'Póliza de accidentes',
                    style: theme.textTheme.bodyMedium,
                  ),
                  minLeadingWidth: 20,
                ),
              ],
            ),
          ),

          const SizedBox(height: 32), // Espacio antes del botón

          // Botón para subir documentos
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Subir documentos…')),
              );
            },
            icon: const Icon(Icons.upload_file), // Añade un icono al botón
            label: const Text('Subir faltantes'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12), // Padding vertical para un botón más alto
              textStyle: const TextStyle(fontSize: 16), // Tamaño de fuente del texto del botón
              foregroundColor: theme.colorScheme.onPrimary, // Color del texto y el icono del botón
              backgroundColor: theme.colorScheme.primary, // Color de fondo del botón
            ),
          ),

          const SizedBox(height: 32), // Espacio antes de la tarjeta de soporte

          // Tarjeta de soporte
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Padding para el contenido
              leading: Icon(Icons.support_agent, color: theme.colorScheme.primary), // Icono de agente, color primario
              title: Text(
                'Soporte: WhatsApp +591 71234567',
                style: theme.textTheme.titleMedium, // Estilo de texto medio
              ),
              trailing: TextButton(
                onPressed: () {
                  // TODO: Implementar la funcionalidad de chat de WhatsApp
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Abriendo chat de WhatsApp...')),
                  );
                },
                child: Text('Chat', style: TextStyle(color: theme.colorScheme.secondary)), // Color secundario para el botón
              ),
            ),
          ),
        ],
      ),
    );
  }
}