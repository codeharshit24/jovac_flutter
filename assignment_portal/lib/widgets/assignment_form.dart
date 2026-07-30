import 'package:flutter/material.dart';

class AssignmentForm extends StatelessWidget {
  final VoidCallback onDatePressed;
  final VoidCallback onTimePressed;
  final VoidCallback onUploadPressed;

  final String date;
  final String time;
  final String file;

  const AssignmentForm({
    super.key,
    required this.onDatePressed,
    required this.onTimePressed,
    required this.onUploadPressed,
    required this.date,
    required this.time,
    required this.file,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text("Submission Date"),
              subtitle: Text(date),
              trailing: ElevatedButton(
                onPressed: onDatePressed,
                child: const Text("Select"),
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text("Submission Time"),
              subtitle: Text(time),
              trailing: ElevatedButton(
                onPressed: onTimePressed,
                child: const Text("Select"),
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text("Assignment File"),
              subtitle: Text(file),
              trailing: ElevatedButton(
                onPressed: onUploadPressed,
                child: const Text("Upload"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
