import 'package:flutter/material.dart';

class GuidelineScreen extends StatelessWidget {
  const GuidelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Submission Guidelines")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: const [
                    Icon(Icons.menu_book, size: 70, color: Colors.deepPurple),
                    SizedBox(height: 15),
                    Text(
                      "Assignment Submission Guidelines",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            guidelineTile(
              Icons.check_circle,
              Colors.green,
              "Submit your assignment before the deadline.",
            ),

            guidelineTile(
              Icons.picture_as_pdf,
              Colors.red,
              "Upload only PDF or ZIP files.",
            ),

            guidelineTile(
              Icons.storage,
              Colors.orange,
              "Maximum allowed file size is 20 MB.",
            ),

            guidelineTile(
              Icons.edit_document,
              Colors.blue,
              "Ensure all project files are included.",
            ),

            guidelineTile(
              Icons.code,
              Colors.deepPurple,
              "Project should compile without errors.",
            ),

            guidelineTile(
              Icons.lock,
              Colors.teal,
              "Do not submit copied work.",
            ),

            guidelineTile(
              Icons.timer,
              Colors.indigo,
              "Late submissions may receive zero marks.",
            ),

            guidelineTile(
              Icons.assignment_turned_in,
              Colors.green,
              "Verify your submission after uploading.",
            ),

            const SizedBox(height: 30),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: const [
                    Text(
                      "Important Note",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "After successful submission you cannot modify your assignment. "
                      "Please verify your files carefully before clicking the Submit button.",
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
                icon: const Icon(Icons.upload_file),
                label: const Text(
                  "Go to Submission",
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, "/submit");
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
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

  static Widget guidelineTile(IconData icon, Color color, String text) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
