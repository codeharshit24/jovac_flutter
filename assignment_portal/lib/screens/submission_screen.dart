import 'package:flutter/material.dart';

import '../widgets/assignment_form.dart';
import '../widgets/custom_button.dart';

class SubmissionScreen extends StatefulWidget {
  const SubmissionScreen({super.key});

  @override
  State<SubmissionScreen> createState() => _SubmissionScreenState();
}

class _SubmissionScreenState extends State<SubmissionScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String selectedFile = "No file selected";

  Future<void> pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  void uploadFile() {
    setState(() {
      selectedFile = "Flutter_Assignment.pdf";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Dummy file selected successfully.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Submit Assignment")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Assignment Submission",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Complete the form below before submitting your assignment.",
            ),

            const SizedBox(height: 25),

            AssignmentForm(
              onDatePressed: pickDate,

              onTimePressed: pickTime,

              onUploadPressed: uploadFile,

              date: selectedDate == null
                  ? "No date selected"
                  : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",

              time: selectedTime == null
                  ? "No time selected"
                  : selectedTime!.format(context),

              file: selectedFile,
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Instructions",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text("• Upload PDF or ZIP file."),

                    SizedBox(height: 8),

                    Text("• Maximum file size is 20 MB."),

                    SizedBox(height: 8),

                    Text("• Submit before deadline."),

                    SizedBox(height: 8),

                    Text("• Verify all files before submission."),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),
            CustomButton(
              text: "Submit Assignment",
              icon: Icons.cloud_upload,
              onPressed: () {
                if (selectedDate == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select submission date."),
                    ),
                  );
                  return;
                }

                if (selectedTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select submission time."),
                    ),
                  );
                  return;
                }

                if (selectedFile == "No file selected") {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please upload your assignment."),
                    ),
                  );
                  return;
                }

                Navigator.pushNamed(context, "/uploading");
              },
            ),

            const SizedBox(height: 15),

            CustomButton(
              text: "Reset Form",
              icon: Icons.refresh,
              onPressed: () {
                setState(() {
                  selectedDate = null;
                  selectedTime = null;
                  selectedFile = "No file selected";
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Form reset successfully.")),
                );
              },
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 3,
              child: ListTile(
                leading: const Icon(
                  Icons.help_outline,
                  color: Colors.deepPurple,
                ),
                title: const Text("Need Help?"),
                subtitle: const Text(
                  "Read the submission guidelines before uploading your assignment.",
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.pushNamed(context, "/guidelines");
                },
              ),
            ),

            const SizedBox(height: 25),

            Card(
              color: Colors.deepPurple.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info, color: Colors.deepPurple),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Make sure all required files are included before submitting. Once submitted, you may not be able to edit your assignment.",
                        style: TextStyle(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
