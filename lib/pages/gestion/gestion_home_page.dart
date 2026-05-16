import 'package:flutter/material.dart';
import 'vehicle_form_page.dart';
import 'vehicle_list_page.dart';

class GestionHomePage extends StatelessWidget {
  const GestionHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulo de gestión'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(
                      'data:image/jpeg;base64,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',
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 220,
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(Icons.broken_image, size: 60),
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: const Color(0x59000000),
                    ),
                  ),
                  const Positioned(
                    left: 18,
                    right: 18,
                    bottom: 18,
                    child: Text(
                      'Gestiona tus vehículos',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                '¿Qué puedes hacer aquí?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Registrar, listar, editar y eliminar vehículos usando un servicio en memoria.',
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 170,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const VehicleListPage(),
                          ),
                        );
                      },
                      child: const Text('Ver listado'),
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const VehicleFormPage(),
                          ),
                        );
                      },
                      child: const Text('Nuevo vehículo'),
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Volver'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
