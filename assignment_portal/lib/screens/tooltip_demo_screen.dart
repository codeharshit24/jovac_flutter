import 'package:flutter/material.dart';

class TooltipDemoScreen extends StatelessWidget {
  const TooltipDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tooltip Demo")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.touch_app, size: 80, color: Colors.deepPurple),

            const SizedBox(height: 20),

            const Text(
              "Flutter Tooltip Widget",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Long press or hover over the buttons below to view their tooltips.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 35),

            Tooltip(
              message: "Upload your assignment",
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload"),
              ),
            ),

            const SizedBox(height: 20),

            Tooltip(
              message: "Choose submission date",
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today),
                label: const Text("Select Date"),
              ),
            ),

            const SizedBox(height: 20),

            Tooltip(
              message: "Choose submission time",
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.access_time),
                label: const Text("Select Time"),
              ),
            ),

            const SizedBox(height: 20),

            Tooltip(
              message: "Read assignment guidelines",
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.menu_book),
                label: const Text("Guidelines"),
              ),
            ),

            const SizedBox(height: 20),

            Tooltip(
              message: "Open Flutter Documentation",
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.language),
                label: const Text("Flutter Docs"),
              ),
            ),

            const SizedBox(height: 35),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: const [
                    Icon(
                      Icons.info_outline,
                      color: Colors.deepPurple,
                      size: 45,
                    ),
                    SizedBox(height: 15),
                    Text(
                      "What is Tooltip?",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "A Tooltip is a small message that appears when the user "
                      "long-presses or hovers over a widget. It helps users "
                      "understand the purpose of buttons and icons.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text(
                  "Back to Home",
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
