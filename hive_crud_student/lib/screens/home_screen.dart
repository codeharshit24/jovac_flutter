import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/student.dart';
import '../services/hive_service.dart';
import '../widgets/student_card.dart';
import 'add_student_screen.dart';
import 'update_student_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Hive CRUD Students",
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddStudentScreen(),
            ),
          );

          setState(() {});
        },
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Student>("students").listenable(),
        builder: (context, Box<Student> box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Text(
                "No Students Found",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: box.length,
            itemBuilder: (context, index) {
              Student student = box.getAt(index)!;

              return StudentCard(
                student: student,
                onEdit: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UpdateStudentScreen(
                        student: student,
                        index: index,
                      ),
                    ),
                  );

                  setState(() {});
                },
                onDelete: () async {
                  bool? delete = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text(
                          "Delete Student",
                        ),
                        content: const Text(
                          "Are you sure you want to delete this student?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                context,
                                false,
                              );
                            },
                            child: const Text(
                              "Cancel",
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(
                                context,
                                true,
                              );
                            },
                            child: const Text(
                              "Delete",
                            ),
                          ),
                        ],
                      );
                    },
                  );

                  if (delete == true) {
                    await HiveService.deleteStudent(
                      index,
                    );

                    setState(() {});
                  }
                },
                index: index,
              );
            },
          );
        },
      ),
    );
  }
}
