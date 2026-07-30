import 'package:flutter/material.dart';

import '../models/student.dart';
import '../services/hive_service.dart';

class UpdateStudentScreen extends StatefulWidget {
  final Student student;
  final int index;

  const UpdateStudentScreen({
    super.key,
    required this.student,
    required this.index,
  });

  @override
  State<UpdateStudentScreen> createState() => _UpdateStudentScreenState();
}

class _UpdateStudentScreenState extends State<UpdateStudentScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController courseController;
  late TextEditingController ageController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.name);

    courseController = TextEditingController(text: widget.student.course);

    ageController = TextEditingController(
      text: widget.student.age.toString(),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    courseController.dispose();
    ageController.dispose();
    super.dispose();
  }

  Future<void> updateStudent() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Student updatedStudent = Student(
      name: nameController.text.trim(),
      course: courseController.text.trim(),
      age: int.parse(ageController.text.trim()),
    );

    await HiveService.updateStudent(
      widget.index,
      updatedStudent,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Student Updated Successfully",
        ),
      ),
    );

    Navigator.pop(context, true);
  }

  InputDecoration inputDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Update Student",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              TextFormField(
                controller: nameController,
                decoration: inputDecoration(
                  "Student Name",
                  Icons.person,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Student Name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: courseController,
                decoration: inputDecoration(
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
                decoration: inputDecoration(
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
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text(
                    "UPDATE STUDENT",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  onPressed: updateStudent,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.close),
                  label: const Text(
                    "CANCEL",
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
