import 'package:flutter/material.dart';

import '../models/student_model.dart';
import '../services/shared_pref_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'dashboard_screen.dart';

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

  String selectedBranch = "Computer Science";
  bool interested = true;

  final List<String> branches = [
    "Computer Science",
    "Information Technology",
    "Electronics",
    "Mechanical",
    "Civil",
    "Electrical",
  ];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final student = await SharedPrefService.getStudent();

    if (student != null) {
      nameController.text = student.name;
      rollController.text = student.rollNo;
      emailController.text = student.email;
      mobileController.text = student.mobile;
      cgpaController.text = student.cgpa;

      selectedBranch = student.branch;
      interested = student.interested;

      setState(() {});
    }
  }

  Future<void> saveData() async {
    if (!_formKey.currentState!.validate()) return;

    StudentModel student = StudentModel(
      name: nameController.text.trim(),
      rollNo: rollController.text.trim(),
      email: emailController.text.trim(),
      mobile: mobileController.text.trim(),
      branch: selectedBranch,
      cgpa: cgpaController.text.trim(),
      interested: interested,
    );

    await SharedPrefService.saveStudent(student);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registration Saved Successfully")),
    );
  }

  void clearForm() {
    nameController.clear();
    rollController.clear();
    emailController.clear();
    mobileController.clear();
    cgpaController.clear();

    selectedBranch = branches.first;
    interested = true;

    setState(() {});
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
        title: const Text("Placement Registration"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Image.asset("assets/images/placement.png", height: 170),

                const SizedBox(height: 20),

                const Text(
                  "Student Placement Registration",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Fill all the details carefully",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 25),

                CustomTextField(
                  controller: nameController,
                  label: "Student Name",
                  icon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Student Name";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                CustomTextField(
                  controller: rollController,
                  label: "Roll Number",
                  icon: Icons.badge,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Roll Number";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                CustomTextField(
                  controller: emailController,
                  label: "Email",
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Email";
                    }

                    if (!value.contains("@")) {
                      return "Enter Valid Email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                CustomTextField(
                  controller: mobileController,
                  label: "Mobile Number",
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Mobile Number";
                    }

                    if (value.length != 10) {
                      return "Enter Valid Mobile Number";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  value: selectedBranch,
                  decoration: InputDecoration(
                    labelText: "Branch",
                    prefixIcon: const Icon(Icons.school),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items:
                      branches
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedBranch = value!;
                    });
                  },
                ),

                const SizedBox(height: 15),

                CustomTextField(
                  controller: cgpaController,
                  label: "CGPA",
                  icon: Icons.star,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter CGPA";
                    }

                    final cgpa = double.tryParse(value);

                    if (cgpa == null) {
                      return "Enter Valid CGPA";
                    }

                    if (cgpa < 0 || cgpa > 10) {
                      return "CGPA must be between 0 and 10";
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 20),

                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SwitchListTile(
                    secondary: const Icon(Icons.work),
                    title: const Text("Interested in Campus Placement"),
                    subtitle: const Text(
                      "Enable if you want placement opportunities",
                    ),
                    value: interested,
                    onChanged: (value) {
                      setState(() {
                        interested = value;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 30),

                CustomButton(
                  text: "Save Registration",
                  icon: Icons.save,
                  onPressed: () async {
                    await saveData();
                  },
                ),

                const SizedBox(height: 15),

                CustomButton(
                  text: "Open Dashboard",
                  icon: Icons.dashboard,
                  color: Colors.green,
                  onPressed: () async {
                    final student = await SharedPrefService.getStudent();

                    if (!mounted) return;

                    if (student == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please save the registration first."),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DashboardScreen(student: student),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),

                CustomButton(
                  text: "Clear Form",
                  icon: Icons.refresh,
                  color: Colors.orange,
                  onPressed: clearForm,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
