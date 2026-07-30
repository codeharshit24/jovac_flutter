import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/student_model.dart';

class EditStudentScreen extends StatefulWidget {
  final Student student;

  const EditStudentScreen({
    super.key,
    required this.student,
  });

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController rollController;
  late TextEditingController emailController;
  late TextEditingController mobileController;
  late TextEditingController cgpaController;

  late String department;
  late String semester;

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

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.studentName);

    rollController = TextEditingController(text: widget.student.rollNumber);

    emailController = TextEditingController(text: widget.student.email);

    mobileController = TextEditingController(text: widget.student.mobile);

    cgpaController =
        TextEditingController(text: widget.student.cgpa.toString());

    department = widget.student.department;
    semester = widget.student.semester;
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

  InputDecoration decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Future<void> updateStudent() async {
    if (!_formKey.currentState!.validate()) return;

    Student updatedStudent = Student(
      id: widget.student.id,
      studentName: nameController.text.trim(),
      rollNumber: rollController.text.trim(),
      email: emailController.text.trim(),
      mobile: mobileController.text.trim(),
      department: department,
      semester: semester,
      cgpa: double.parse(cgpaController.text.trim()),
    );

    await DatabaseHelper.instance.updateStudent(updatedStudent);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Updated Successfully"),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Student"),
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
                decoration: decoration("Student Name", Icons.person),
                validator: (value) => value == null || value.isEmpty
                    ? "Enter Student Name"
                    : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: rollController,
                decoration: decoration("Roll Number", Icons.badge),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter Roll Number" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: decoration("Email", Icons.email),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter Email" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                decoration: decoration("Mobile Number", Icons.phone),
                validator: (value) => value == null || value.isEmpty
                    ? "Enter Mobile Number"
                    : null,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: department,
                decoration: decoration("Department", Icons.school),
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
                decoration: decoration("Semester", Icons.calendar_month),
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
                decoration: decoration("CGPA", Icons.grade),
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
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Update Student"),
                  onPressed: updateStudent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
