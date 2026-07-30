import 'package:flutter/material.dart';

class StudentDetails extends StatelessWidget {
  const StudentDetails({super.key});

  Widget detailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.black87),
          const SizedBox(width: 15),

          Expanded(
            flex: 2,
            child: Text(title, style: const TextStyle(fontSize: 16)),
          ),

          Expanded(
            flex: 3,
            child: SelectableText(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.deepPurple.shade100,
                  child: const Icon(Icons.person, color: Colors.deepPurple),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Student Details",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),

            const Divider(height: 30),

            detailRow(Icons.person, "Student Name", "Rahul Sharma"),

            detailRow(Icons.email, "Email", "rahul@gmail.com"),

            detailRow(Icons.phone, "Mobile", "+91 9876543210"),

            detailRow(Icons.badge, "Roll Number", "CS202501"),

            detailRow(
              Icons.language,
              "College Website",
              "www.fluttercollege.com",
            ),
          ],
        ),
      ),
    );
  }
}
