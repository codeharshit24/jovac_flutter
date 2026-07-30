import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(radius: 45, child: Icon(Icons.person, size: 45)),
                SizedBox(height: 15),
                Text(
                  "Pankaj Kapoor",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text("B.Tech Computer Science"),
                Text("Roll No: 101"),
                Text("Email: pankaj@example.com"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
