import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/botones/boton.dart';

class HomeEmpresaPending extends StatelessWidget {
  const HomeEmpresaPending({super.key});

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
                  /*
                  Icon(
                    Icons.info,
                    color: theme.colorScheme.onSurface, // Color del icono según el tema
                  ),
                  */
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
            'Datos de la empresa',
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

          const SizedBox(height: 32), // Espacio antes del botón

          // Botón para subir documentos
          Boton1(
            label: 'Subir documentos',
            color: BotonColor.color2,
            borde: BotonBorde.borde1,
            iconoIzquierdo: Icons.upload_file,
            iconoDerecho: Icons.upload_file,
            onPressed: () {
              print('Botón presionado');
            },
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}