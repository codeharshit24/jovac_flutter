import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/student_model.dart';
import 'edit_student_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  List<Student> students = [];
  List<Student> filteredStudents = [];

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    students = await DatabaseHelper.instance.getStudents();
    filteredStudents = students;
    setState(() {});
  }

  void searchStudent(String value) {
    setState(() {
      filteredStudents = students.where((student) {
        return student.studentName
                .toLowerCase()
                .contains(value.toLowerCase()) ||
            student.rollNumber.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  Future<void> deleteStudent(int id) async {
    await DatabaseHelper.instance.deleteStudent(id);
    loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registered Students"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchStudent,
              decoration: InputDecoration(
                hintText: "Search by Name or Roll No",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: filteredStudents.isEmpty
                  ? const Center(
                      child: Text(
                        "No Students Found",
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 20,
                        columns: const [
                          DataColumn(label: Text("Name")),
                          DataColumn(label: Text("Roll")),
                          DataColumn(label: Text("Dept")),
                          DataColumn(label: Text("Sem")),
                          DataColumn(label: Text("CGPA")),
                          DataColumn(label: Text("Actions")),
                        ],
                        rows: filteredStudents.map((student) {
                          return DataRow(
                            cells: [
                              DataCell(Text(student.studentName)),
                              DataCell(Text(student.rollNumber)),
                              DataCell(Text(student.department)),
                              DataCell(Text(student.semester)),
                              DataCell(Text(student.cgpa.toString())),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => EditStudentScreen(
                                              student: student,
                                            ),
                                          ),
                                        );

                                        loadStudents();
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () async {
                                        bool? confirm = await showDialog<bool>(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            title: const Text("Delete Student"),
                                            content: const Text(
                                              "Are you sure you want to delete this student?",
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context, false);
                                                },
                                                child: const Text("Cancel"),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context, true);
                                                },
                                                child: const Text("Delete"),
                                              ),
                                            ],
                                          ),
                                        );

                                        if (confirm == true) {
                                          deleteStudent(student.id!);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
