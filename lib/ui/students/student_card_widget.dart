import 'package:flutter/material.dart';

import '../../domain/student.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({
    super.key,
    required this.student,
    this.onTap,
  });

  final Student student;
  final VoidCallback? onTap; // qué hacer al tocar: lo decide quien la usa

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(student.name[0])),
        title: Text(student.name),
        subtitle: Text(student.career),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
