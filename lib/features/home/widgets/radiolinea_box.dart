import 'package:flutter/material.dart';
import 'package:my_app/shared/theme/app_colors.dart';

class RadiolineaBox extends StatelessWidget {
  final String nombre;
  final String imagen;
  final bool isSelected;
  final VoidCallback onTap;

  const RadiolineaBox({
    super.key,
    required this.nombre,
    required this.imagen,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        constraints: const BoxConstraints(minHeight: 120),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.red.shade50 : AppColors.fondoRadiolinea,
          border: Border.all(
            color: isSelected ? Colors.red : Colors.transparent,
            //color: isSelected ? Colors.blueAccent : Colors.transparent,
            width: isSelected ? 2 : 0,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.sombra,
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  imagen,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                nombre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// Nuevo widget contenedor para la lista de radiolineas
class ListaRadiolineas extends StatefulWidget {
  const ListaRadiolineas({super.key});

  @override
  State<ListaRadiolineas> createState() => _ListaRadiolineasState();
}

class _ListaRadiolineasState extends State<ListaRadiolineas> {
  int selectedIndex = 0;

  final List<Map<String, String>> radiolineas = [
    {'nombre': 'La rosa', 'imagen': 'assets/icon/app_icon.png'},
    {'nombre': 'Servicio Norte', 'imagen': 'assets/icon/app_icon.png'},
    {'nombre': 'Taxi Sacaba', 'imagen': 'assets/icon/app_icon.png'},
    {'nombre': 'Radiolinea Radiolinea', 'imagen': 'assets/icon/app_icon.png'},
    {'nombre': 'Radiolinea 3', 'imagen': 'assets/icon/app_icon.png'},
    {'nombre': 'Ver más', 'imagen': 'assets/icon/app_icon.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: List.generate(radiolineas.length, (index) {
          final item = radiolineas[index];
          return RadiolineaBox(
            nombre: item['nombre']!,
            imagen: item['imagen']!,
            isSelected: selectedIndex == index,
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              print('Seleccionado: ${item['nombre']}');
            },
          );
        }),
      ),
    );
  }
}


