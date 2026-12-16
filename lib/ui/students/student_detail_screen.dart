import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/student_repository.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({
    super.key,
    required this.repository,
    required this.studentId,
  });

  final StudentRepository repository;
  final String studentId; // llega desde la ruta /students/:id

  @override
  Widget build(BuildContext context) {
    final student = repository.getById(studentId);

    if (student == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Estudiante')),
        body: const Center(child: Text('No se encontró el estudiante')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(student.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              student.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Carrera: ${student.career}'),
            Text('Correo: ${student.email}'),
            const SizedBox(height: 20),
            const Text(
              'Esta pantalla NO pertenece al ShellRoute.',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            FilledButton.icon(
              onPressed: () => context.push('/chat'),
              icon: const Icon(Icons.chat),
              label: const Text('Abrir chat'),
            ),
          ],
        ),
      ),
    );
  }
}
