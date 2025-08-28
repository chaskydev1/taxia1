import 'package:flutter/material.dart';

class ImageSection extends StatelessWidget {
  const ImageSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 120,
        height: 120,
        color: Colors.grey[300], // Aquí tu imagen real con Image.asset(...) si quieres
        child: const Icon(Icons.image, size: 60, color: Colors.grey),
      ),
    );
  }
}
