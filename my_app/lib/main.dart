import 'package:flutter/material.dart';

void main() {
  runApp(const StudentIDCardApp());
}

class StudentIDCardApp extends StatelessWidget {
  const StudentIDCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Student ID Card",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Student ID Card"),
          centerTitle: false,
        ),
        body: Center(
          child: Container(
            width: 320,
            height: 380,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.account_circle, size: 120, color: Colors.blue),
                SizedBox(height: 20),
                Text(
                  "Rahul Sharma",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text(
                  "B.Tech CSE",
                  style: TextStyle(fontSize: 22, color: Colors.blue),
                ),
                SizedBox(height: 25),
                Text(
                  "Roll No: 101",
                  style: TextStyle(fontSize: 20, color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
