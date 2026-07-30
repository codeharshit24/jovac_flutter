import 'package:flutter/material.dart';

import '../models/assignment.dart';
import '../widgets/assignment_card.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Assignment assignment = Assignment(
      title: "Flutter Assignment",
      subject: "Mobile Application Development",
      faculty: "Dr. Rajesh Sharma",
      dueDate: "25 July 2026",
      dueTime: "11:59 PM",
      status: "Pending Submission",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Assignment Portal"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AssignmentCard(assignment: assignment),

            const SizedBox(height: 20),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 30),

                        SizedBox(width: 10),

                        Text(
                          "Assignment Features",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    featureTile(
                      Icons.calendar_today,
                      Colors.blue,
                      "Choose Submission Date",
                    ),

                    featureTile(
                      Icons.access_time,
                      Colors.green,
                      "Choose Submission Time",
                    ),

                    featureTile(
                      Icons.upload_file,
                      Colors.orange,
                      "Upload Assignment",
                    ),

                    featureTile(
                      Icons.hourglass_bottom,
                      Colors.red,
                      "Progress Indicator",
                    ),

                    featureTile(
                      Icons.check_circle,
                      Colors.teal,
                      "Submission Success",
                    ),

                    featureTile(Icons.star_rate, Colors.amber, "Rating Widget"),

                    featureTile(
                      Icons.language,
                      Colors.deepPurple,
                      "Flutter Documentation",
                    ),

                    featureTile(Icons.info, Colors.indigo, "Tooltip Widget"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 5,

              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  children: [
                    const Text(
                      "Quick Statistics",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        statisticCard("Total", "10", Colors.deepPurple),

                        const SizedBox(width: 10),

                        statisticCard("Submitted", "8", Colors.green),

                        const SizedBox(width: 10),

                        statisticCard("Pending", "2", Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            CustomButton(
              text: "Submit Assignment",
              icon: Icons.upload_file,
              onPressed: () {
                Navigator.pushNamed(context, "/submit");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              text: "Submission Guidelines",
              icon: Icons.menu_book,
              onPressed: () {
                Navigator.pushNamed(context, "/guidelines");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              text: "Rate Assignment",
              icon: Icons.star,
              onPressed: () {
                Navigator.pushNamed(context, "/rating");
              },
            ),
            const SizedBox(height: 15),

            CustomButton(
              text: "Flutter Documentation",
              icon: Icons.language,
              onPressed: () {
                Navigator.pushNamed(context, "/docs");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              text: "Tooltip Demo",
              icon: Icons.info_outline,
              onPressed: () {
                Navigator.pushNamed(context, "/tooltip");
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: "Assignment",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget featureTile(IconData icon, Color color, String title) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
    );
  }

  Widget statisticCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
