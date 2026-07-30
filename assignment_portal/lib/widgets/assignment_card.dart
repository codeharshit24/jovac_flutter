import 'package:flutter/material.dart';
import '../models/assignment.dart';

class AssignmentCard extends StatelessWidget {
  final Assignment assignment;

  const AssignmentCard({super.key, required this.assignment});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.assignment, color: Colors.deepPurple),
              title: Text(
                assignment.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(assignment.subject),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Faculty"),
              subtitle: Text(assignment.faculty),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text("Due Date"),
              subtitle: Text(assignment.dueDate),
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text("Due Time"),
              subtitle: Text(assignment.dueTime),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Status"),
              subtitle: Text(assignment.status),
            ),
          ],
        ),
      ),
    );
  }
}
