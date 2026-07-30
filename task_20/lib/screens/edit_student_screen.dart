import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/student_model.dart';

class EditStudentScreen extends StatefulWidget {
  final Student student;

  const EditStudentScreen({super.key, required this.student});

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  late TextEditingController nameController;
  late TextEditingController rollController;
  late TextEditingController emailController;
  late TextEditingController mobileController;
  late TextEditingController cgpaController;

  late String department;
  late String semester;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.studentName);

    rollController = TextEditingController(text: widget.student.rollNumber);

    emailController = TextEditingController(text: widget.student.email);

    mobileController = TextEditingController(text: widget.student.mobile);

    cgpaController = TextEditingController(
      text: widget.student.cgpa.toString(),
    );

    department = widget.student.department;
    semester = widget.student.semester;
  }

  Future<void> updateStudent() async {
    if (_formKey.currentState!.validate()) {
      Student updatedStudent = Student(
        id: widget.student.id,
        studentName: nameController.text,
        rollNumber: rollController.text,
        email: emailController.text,
        mobile: mobileController.text,
        department: department,
        semester: semester,
        cgpa: double.parse(cgpaController.text),
      );

      await DatabaseHelper.instance.updateStudent(updatedStudent);

      if (!mounted) return;

      Navigator.pop(context, true);
    }
  }

  Widget buildField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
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
        title: const Text("Edit Student"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              buildField("Student Name", nameController, Icons.person),

              buildField("Roll Number", rollController, Icons.badge),

              buildField("Email", emailController, Icons.email),

              buildField("Mobile", mobileController, Icons.phone),

              DropdownButtonFormField<String>(
                value: department,
                decoration: const InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(),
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
                decoration: const InputDecoration(
                  labelText: "Semester",
                  border: OutlineInputBorder(),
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

              buildField("CGPA", cgpaController, Icons.grade),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Update Student"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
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
