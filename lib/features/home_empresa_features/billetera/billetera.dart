import 'package:flutter/material.dart';
import 'package:my_app/shared/widgets/app_bar/app_bar.dart';
import 'package:my_app/shared/widgets/botones/boton.dart'; // Assuming Boton1 is here
import 'package:my_app/shared/widgets/botones/btn_fijo_abajo.dart'; // If needed for custom button

class BilleteraScreen extends StatefulWidget {
  const BilleteraScreen({super.key});

  @override
  State<BilleteraScreen> createState() => _BilleteraScreenState();
}

class _BilleteraScreenState extends State<BilleteraScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _guardar() async {
    // Lógica para guardar
  }

  // Método para cambiar la pantalla del PageView
  void _cambiarPantalla(int index) {
    _pageController.jumpToPage(index);  // Cambia la página del PageView al índice seleccionado
  }

  // Método para construir los KPIs con acción de cambio de pantalla
  Widget _buildKpi(String title, String value, IconData icon, int index) {
    return GestureDetector(
      onTap: () => _cambiarPantalla(index),  // Cambia la pantalla al índice correspondiente
      child: Container(
        width: 120,  // Controla el ancho de cada KPI
        height: 100,  // Controla la altura de cada KPI
        margin: EdgeInsets.only(right: 16),  // Espaciado entre KPIs
        decoration: BoxDecoration(
          color: Colors.blue[50],  // Color de fondo del KPI
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.3), spreadRadius: 1, blurRadius: 4),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.blue),
              SizedBox(height: 8),
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              Text(value, style: TextStyle(fontSize: 18, color: Colors.green)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar1(
        titleSize: TitleSize.big,
        titulo: 'Billetera',
        leftAction: LeftAction.back,
        iconoIzquierda: Icons.arrow_back,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila de KPIs
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildKpi('Todo', '123', Icons.dashboard, 0),
                _buildKpi('Recargas', '50', Icons.add_circle, 1),
                _buildKpi('Comisiones', '5', Icons.attach_money, 2),
              ],
            ),
            SizedBox(height: 20),
            // Deslizamiento entre pantallas (PageView)
            Expanded(
              child: PageView(
                controller: _pageController,
                children: [
                  // Pantalla 1 con su contenido
                  Container(
                    color: Colors.red[100],
                    child: Center(child: Text('Pantalla Todo: 123', style: TextStyle(fontSize: 24))),
                  ),
                  // Pantalla 2 con su contenido
                  Container(
                    color: Colors.blue[100],
                    child: Center(child: Text('Pantalla Recargas: 50', style: TextStyle(fontSize: 24))),
                  ),
                  // Pantalla 3 con su contenido
                  Container(
                    color: Colors.green[100],
                    child: Center(child: Text('Pantalla Comisiones: 5', style: TextStyle(fontSize: 24))),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Boton1(
            label: 'Recargar Saldo',
            color: BotonColor.color1,
            borde: BotonBorde.borde1,
            iconoIzquierdo: Icons.attach_money,
            iconoDerecho: Icons.attach_money,
            onPressed: _guardar,
          ),
        ),
      ),
    );
  }
}
