import 'package:flutter/material.dart';

class AssignmentScreen extends StatelessWidget {
  const AssignmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignments"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Flutter Navigation Assignment"),
              subtitle: Text("Due: 25 May 2025"),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Java Programming Lab"),
              subtitle: Text("Due: 28 May 2025"),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Database Project"),
              subtitle: Text("Due: 30 May 2025"),
            ),
          ),
        ],
      ),
    );
  }
}
