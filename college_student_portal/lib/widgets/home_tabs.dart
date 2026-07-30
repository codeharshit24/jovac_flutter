import 'package:flutter/material.dart';

class HomeTabs extends StatelessWidget {
  const HomeTabs({super.key});

  Widget buildCourseCard(
    String title,
    String teacher,
    Color color,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Faculty: $teacher"),
      ),
    );
  }

  Widget buildNoticeCard(String title, String date) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: const Icon(Icons.notifications, color: Colors.deepPurple),
        title: Text(title),
        subtitle: Text(date),
      ),
    );
  }

  Widget buildResultCard(String subject, String marks) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: const Icon(Icons.school, color: Colors.green),
        title: Text(subject),
        trailing: Text(
          marks,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      children: [
        ListView(
          children: [
            buildCourseCard(
              "Flutter Development",
              "Mr. Sharma",
              Colors.blue,
              Icons.phone_android,
            ),
            buildCourseCard(
              "Java Programming",
              "Ms. Gupta",
              Colors.orange,
              Icons.code,
            ),
            buildCourseCard(
              "Python Programming",
              "Mr. Verma",
              Colors.green,
              Icons.computer,
            ),
          ],
        ),

        ListView(
          children: [
            buildNoticeCard("Holiday Tomorrow", "20 May 2025"),
            buildNoticeCard("Flutter Assignment Due", "22 May 2025"),
            buildNoticeCard("Mid Semester Starts", "1 June 2025"),
          ],
        ),

        ListView(
          children: [
            buildResultCard("Flutter", "95"),
            buildResultCard("Java", "90"),
            buildResultCard("Python", "93"),
            buildResultCard("Database", "91"),
          ],
        ),
      ],
    );
  }
}
