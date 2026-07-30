import 'package:flutter/material.dart';
import '../models/student.dart';
import 'edit_course_screen.dart';

class StudentDetailsScreen extends StatefulWidget {
  final Student student;

  const StudentDetailsScreen({super.key, required this.student});

  @override
  State<StudentDetailsScreen> createState() => _StudentDetailsScreenState();
}

class _StudentDetailsScreenState extends State<StudentDetailsScreen> {
  late String currentCourse;

  @override
  void initState() {
    super.initState();
    currentCourse = widget.student.course;
  }

  Future<void> editCourse() async {
    final result = await Navigator.pushNamed(
      context,
      EditCourseScreen.routeName,
      arguments: currentCourse,
    );

    if (result != null) {
      setState(() {
        currentCourse = result as String;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Details"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Student Details",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 20),

                    ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: const Text("Name"),
                      subtitle: Text(widget.student.name),
                    ),

                    ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.badge)),
                      title: const Text("Roll Number"),
                      subtitle: Text(widget.student.rollNo),
                    ),

                    ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.school)),
                      title: const Text("Course"),
                      subtitle: Text(
                        currentCourse,
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit),
                label: const Text("Edit Course"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: editCourse,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text("Go Back"),
                onPressed: () {
                  Navigator.pop(context, currentCourse);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
