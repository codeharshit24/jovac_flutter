import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/edit_course_screen.dart';

void main() {
  runApp(const StudentNavigatorApp());
}

class StudentNavigatorApp extends StatelessWidget {
  const StudentNavigatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Information Navigator',
      theme: ThemeData(primarySwatch: Colors.blue),

      home: const HomeScreen(),

      routes: {
        EditCourseScreen.routeName: (context) => const EditCourseScreen(),
      },
    );
  }
}
