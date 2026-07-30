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

  Future<void> registerStudent() async {
    if (_formKey.currentState!.validate()) {
      Student student = Student(
        studentName: nameController.text,
        rollNumber: rollController.text,
        email: emailController.text,
        mobile: mobileController.text,
        department: department,
        semester: semester,
        cgpa: double.parse(cgpaController.text),
      );

      await DatabaseHelper.instance.insertStudent(student);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Student Registered Successfully"),
          backgroundColor: Colors.green,
        ),
      );

      nameController.clear();
      rollController.clear();
      emailController.clear();
      mobileController.clear();
      cgpaController.clear();
    }
  }

  Widget buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Enter $label";
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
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
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              buildTextField("Student Name", nameController, Icons.person),

              buildTextField("Roll Number", rollController, Icons.badge),

              buildTextField(
                "Email Address",
                emailController,
                Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),

              buildTextField(
                "Mobile Number",
                mobileController,
                Icons.phone,
                keyboardType: TextInputType.phone,
              ),

              DropdownButtonFormField<String>(
                value: department,
                decoration: InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Computer Science",
                    child: Text("Computer Science"),
                  ),
                  DropdownMenuItem(value: "IT", child: Text("IT")),
                  DropdownMenuItem(value: "ECE", child: Text("ECE")),
                  DropdownMenuItem(
                    value: "Mechanical",
                    child: Text("Mechanical"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    department = value!;
                  });
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: semester,
                decoration: InputDecoration(
                  labelText: "Semester",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: List.generate(
                  8,
                  (index) => DropdownMenuItem(
                    value: "Semester ${index + 1}",
                    child: Text("Semester ${index + 1}"),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    semester = value!;
                  });
                },
              ),

              const SizedBox(height: 15),

              buildTextField(
                "CGPA",
                cgpaController,
                Icons.grade,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: registerStudent,
                  icon: const Icon(Icons.save),
                  label: const Text("Register Student"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 50,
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
