import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/student_model.dart';
import 'student_list_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final rollController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final cgpaController = TextEditingController();

  String department = "Computer Science";
  String semester = "Semester 1";

  final List<String> departments = [
    "Computer Science",
    "Information Technology",
    "Electronics",
    "Mechanical",
    "Civil",
  ];

  final List<String> semesters = [
    "Semester 1",
    "Semester 2",
    "Semester 3",
    "Semester 4",
    "Semester 5",
    "Semester 6",
    "Semester 7",
    "Semester 8",
  ];

  InputDecoration decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Future<void> registerStudent() async {
    if (!_formKey.currentState!.validate()) return;

    Student student = Student(
      studentName: nameController.text.trim(),
      rollNumber: rollController.text.trim(),
      email: emailController.text.trim(),
      mobile: mobileController.text.trim(),
      department: department,
      semester: semester,
      cgpa: double.parse(cgpaController.text.trim()),
    );

    await DatabaseHelper.instance.insertStudent(student);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Registered Successfully"),
      ),
    );

    nameController.clear();
    rollController.clear();
    emailController.clear();
    mobileController.clear();
    cgpaController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    rollController.dispose();
    emailController.dispose();
    mobileController.dispose();
    cgpaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Registration"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: decoration(
                  "Student Name",
                  Icons.person,
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter Student Name" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: rollController,
                decoration: decoration(
                  "Roll Number",
                  Icons.badge,
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter Roll Number" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: decoration(
                  "Email Address",
                  Icons.email,
                ),
                validator: (value) => value!.isEmpty ? "Enter Email" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                decoration: decoration(
                  "Mobile Number",
                  Icons.phone,
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter Mobile Number" : null,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: department,
                decoration: decoration(
                  "Department",
                  Icons.school,
                ),
                items: departments
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    department = value!;
                  });
                },
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: semester,
                decoration: decoration(
                  "Semester",
                  Icons.calendar_month,
                ),
                items: semesters
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    semester = value!;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: cgpaController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: decoration(
                  "CGPA",
                  Icons.grade,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter CGPA";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter Valid CGPA";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Register Student"),
                  onPressed: registerStudent,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.list),
                  label: const Text("View Students"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const StudentListScreen(),
                      ),
                    );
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
