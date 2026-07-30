import 'package:flutter/material.dart';

class EditCourseScreen extends StatefulWidget {
  static const String routeName = "/editCourse";

  const EditCourseScreen({super.key});

  @override
  State<EditCourseScreen> createState() => _EditCourseScreenState();
}

class _EditCourseScreenState extends State<EditCourseScreen> {
  String? selectedCourse;
  bool initialized = false;

  @override
  Widget build(BuildContext context) {
    if (!initialized) {
      selectedCourse = ModalRoute.of(context)!.settings.arguments as String;
      initialized = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Course"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Select New Course",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            RadioListTile<String>(
              title: const Text("Flutter"),
              value: "Flutter",
              groupValue: selectedCourse,
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Java"),
              value: "Java",
              groupValue: selectedCourse,
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Python"),
              value: "Python",
              groupValue: selectedCourse,
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("AI"),
              value: "AI",
              groupValue: selectedCourse,
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, selectedCourse);
                },
                child: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
