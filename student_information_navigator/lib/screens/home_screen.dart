import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final nameController = TextEditingController();
  final rollController = TextEditingController();

  String selectedCourse = "Flutter";
  String updatedCourse = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Information"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.school, size: 100, color: Colors.blue),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Student Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: rollController,
              decoration: const InputDecoration(
                labelText: "Roll Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: selectedCourse,
              decoration: const InputDecoration(
                labelText: "Select Course",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "Flutter", child: Text("Flutter")),
                DropdownMenuItem(value: "Java", child: Text("Java")),
                DropdownMenuItem(value: "Python", child: Text("Python")),
                DropdownMenuItem(value: "AI", child: Text("AI")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCourse = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.open_in_new),
                label: const Text("View Details"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  Student student = Student(
                    name: nameController.text,
                    rollNo: rollController.text,
                    course: selectedCourse,
                  );

                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StudentDetailsScreen(student: student),
                    ),
                  );

                  if (result != null) {
                    setState(() {
                      updatedCourse = result;
                    });
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            if (updatedCourse.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Updated Course : $updatedCourse",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
