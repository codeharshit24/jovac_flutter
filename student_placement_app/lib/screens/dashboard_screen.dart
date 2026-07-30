import 'package:flutter/material.dart';

import '../models/student_model.dart';
import '../services/shared_pref_service.dart';

class DashboardScreen extends StatelessWidget {
  final StudentModel student;

  const DashboardScreen({super.key, required this.student});

  Widget buildTile(IconData icon, String title, String value) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Dashboard"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const CircleAvatar(radius: 55, child: Icon(Icons.person, size: 60)),

            const SizedBox(height: 20),

            const Text(
              "Placement Registration Details",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            buildTile(Icons.person, "Student Name", student.name),

            buildTile(Icons.badge, "Roll Number", student.rollNo),

            buildTile(Icons.email, "Email", student.email),

            buildTile(Icons.phone, "Mobile", student.mobile),

            buildTile(Icons.school, "Branch", student.branch),

            buildTile(Icons.star, "CGPA", student.cgpa),

            buildTile(
              Icons.work,
              "Placement Interest",
              student.interested ? "Interested" : "Not Interested",
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit),

                label: const Text(
                  "Edit Registration",
                  style: TextStyle(fontSize: 17),
                ),

                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.delete),

                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

                label: const Text(
                  "Delete Registration",
                  style: TextStyle(fontSize: 17),
                ),

                onPressed: () async {
                  bool? confirm = await showDialog<bool>(
                    context: context,

                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Delete Record"),

                        content: const Text(
                          "Are you sure you want to delete the registration?",
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },

                            child: const Text("Cancel"),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, true);
                            },

                            child: const Text("Delete"),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {
                    await SharedPrefService.deleteStudent();

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Registration Deleted Successfully"),
                      ),
                    );

                    Navigator.pop(context);
                  }
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
