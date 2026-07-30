import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final rollController = TextEditingController();
  final cityController = TextEditingController();

  String? selectedCourse;

  final List<String> courses = [
    "B.Tech Computer Science",
    "B.Tech Information Technology",
    "BCA",
    "MCA",
    "MBA",
    "B.Com",
  ];

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    rollController.dispose();
    cityController.dispose();
    super.dispose();
  }

  void resetForm() {
    nameController.clear();
    emailController.clear();
    mobileController.clear();
    rollController.clear();
    cityController.clear();

    setState(() {
      selectedCourse = null;
    });

    _formKey.currentState?.reset();
  }

  void showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.greenAccent,
                  child: Icon(Icons.check, color: Colors.green, size: 40),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Student Registered Successfully!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text("Name"),
                  subtitle: Text(nameController.text),
                ),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text("Email"),
                  subtitle: Text(emailController.text),
                ),
                ListTile(
                  leading: const Icon(Icons.phone),
                  title: const Text("Mobile"),
                  subtitle: Text(mobileController.text),
                ),
                ListTile(
                  leading: const Icon(Icons.badge),
                  title: const Text("Roll No"),
                  subtitle: Text(rollController.text),
                ),
                ListTile(
                  leading: const Icon(Icons.menu_book),
                  title: const Text("Course"),
                  subtitle: Text(selectedCourse ?? ""),
                ),
                ListTile(
                  leading: const Icon(Icons.location_on),
                  title: const Text("City"),
                  subtitle: Text(cityController.text),
                ),
              ],
            ),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Registration")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.deepPurple.shade100,
                child: const Icon(
                  Icons.school,
                  size: 45,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Student Registration",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Please fill in the details to register",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),

              CustomTextField(
                controller: nameController,
                label: "Full Name",
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your full name";
                  }
                  return null;
                },
              ),

              CustomTextField(
                controller: emailController,
                label: "Email Address",
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email address";
                  }

                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return "Enter a valid email";
                  }

                  return null;
                },
              ),

              CustomTextField(
                controller: mobileController,
                label: "Mobile Number",
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter mobile number";
                  }

                  if (value.length != 10) {
                    return "Enter 10 digit mobile number";
                  }

                  return null;
                },
              ),

              CustomTextField(
                controller: rollController,
                label: "Roll Number",
                icon: Icons.badge,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your roll number";
                  }
                  return null;
                },
              ),

              DropdownButtonFormField<String>(
                value: selectedCourse,
                decoration: const InputDecoration(
                  labelText: "Course",
                  prefixIcon: Icon(Icons.menu_book),
                ),
                validator: (value) {
                  if (value == null) {
                    return "Please select your course";
                  }
                  return null;
                },
                items: courses.map((course) {
                  return DropdownMenuItem(value: course, child: Text(course));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                  });
                },
              ),

              const SizedBox(height: 18),

              CustomTextField(
                controller: cityController,
                label: "City",
                icon: Icons.location_on,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your city";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: resetForm,
                      icon: const Icon(Icons.refresh, color: Colors.red),
                      label: const Text(
                        "Reset",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text("Submit"),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          showSuccessDialog();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
