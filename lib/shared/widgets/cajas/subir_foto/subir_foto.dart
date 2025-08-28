// ... imports
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SubirFotoWidget extends StatefulWidget {
  final IconData icono;
  final String texto;
  final void Function(File file)? onPicked;
  final String? initialUrl;

  // 👇 NUEVO: permite pasar un File inicial cargado desde el page
  final File? initialFile;

  const SubirFotoWidget({
    super.key,
    this.icono = Icons.upload,
    this.texto = "Subir logo",
    this.onPicked,
    this.initialUrl,
    this.initialFile, // 👈 NUEVO (opcional, mantiene compatibilidad)
  });

  @override
  State<SubirFotoWidget> createState() => _SubirFotoWidgetState();
}

class _SubirFotoWidgetState extends State<SubirFotoWidget> {
  File? _logoFile;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final file = File(picked.path);
      setState(() => _logoFile = file);
      widget.onPicked?.call(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    // 👇 Prioridad:
    // 1) _logoFile (si el usuario ya eligió dentro del widget)
    // 2) widget.initialFile (archivo cargado desde el page)
    // 3) widget.initialUrl (URL de la nube)
    ImageProvider? bgImage;
    final localFile = _logoFile ?? widget.initialFile;
    if (localFile != null) {
      bgImage = FileImage(localFile);
    } else if ((widget.initialUrl ?? '').isNotEmpty) {
      bgImage = NetworkImage(widget.initialUrl!);
    }

    return Center(
      child: GestureDetector(
        onTap: _pickImage,
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey),
            color: Colors.grey[200],
            image: (bgImage != null)
                ? DecorationImage(image: bgImage, fit: BoxFit.cover)
                : null,
          ),
          child: (bgImage == null)
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(widget.icono, size: 32, color: Colors.grey),
                    const SizedBox(height: 4),
                    Text(
                      widget.texto,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              : null,
        ),
      ),
    );
  }
}



/* Ejemplo de uso:
SubirFotoWidget(
  icono: Icons.upload,
  texto: "Subir Logo",
  initialFile: _imgFile, // <- img local
  initialUrl: _imgUrl,   // <- img nube
  onPicked: (file) {
    setState(() {
      _imgFile = file;   // se verá de inmediato dentro del propio widget
      _imgUrl  = null;   // opcional: si elegiste local, limpia la url
    });
  },
),
*/