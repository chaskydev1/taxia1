import 'package:flutter/material.dart';

class KpiSelector extends StatelessWidget {
  final String pendientes;
  final String enCurso;
  final String completados;
  final int currentIndex;                 // 0-2
  final void Function(int)? onTap;        // callback opcional

  const KpiSelector({
    super.key,
    required this.pendientes,
    required this.enCurso,
    required this.completados,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final counts = [pendientes, enCurso, completados];
    final labels = ['Pendientes', 'En curso', 'Completados'];

    return Row(
      children: List.generate(3, (i) {
        final selected = i == currentIndex;
        return Expanded(
          child: GestureDetector(
            onTap: () => onTap?.call(i),
            child: Card(
              color: selected ? Colors.blue.shade50 : null,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Text(counts[i],
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(labels[i], style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}