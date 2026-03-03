import 'package:flutter/material.dart';

class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Recibe los argumentos enviados desde FormPage
    final datos = ModalRoute.of(context)!.settings.arguments as Map;

    final nombre = datos['nombre'];
    final edad = datos['edad'];
    final correo = datos['correo'];

    return Scaffold(
      appBar: AppBar(title: const Text('Resumen')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Datos registrados',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text('Nombre: $nombre', style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 10),

            Text('Edad: $edad', style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 10),

            Text('Correo: $correo', style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Regresar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
