import 'package:flutter/material.dart';

import '../models/student.dart';
import '../services/hive_service.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final courseController = TextEditingController();
  final ageController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    courseController.dispose();
    ageController.dispose();
    super.dispose();
  }

  Future<void> saveStudent() async {
    if (!_formKey.currentState!.validate()) return;

    Student student = Student(
      name: nameController.text.trim(),
      course: courseController.text.trim(),
      age: int.parse(ageController.text.trim()),
    );

    await HiveService.addStudent(student);

    if (!mounted) return;

    Navigator.pop(context);
  }

  InputDecoration decoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Student"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: decoration(
                  "Name",
                  Icons.person,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: courseController,
                decoration: decoration(
                  "Course",
                  Icons.school,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Course";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: decoration(
                  "Age",
                  Icons.cake,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Age";
                  }

                  if (int.tryParse(value) == null) {
                    return "Enter Valid Age";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: saveStudent,
                  child: const Text(
                    "ADD STUDENT",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "CANCEL",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
