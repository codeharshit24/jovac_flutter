import 'package:flutter/material.dart';

class MarksheetTable extends StatelessWidget {
  const MarksheetTable({super.key});

  TableRow buildRow(
    String subject,
    String maxMarks,
    String obtained,
    bool isHeader,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeader ? Colors.deepPurple : Colors.white,
      ),
      children: [
        tableCell(subject, isHeader),
        tableCell(maxMarks, isHeader),
        tableCell(obtained, isHeader),
      ],
    );
  }

  Widget tableCell(String text, bool header) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: header ? Colors.white : Colors.black,
            fontWeight: header ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget statCard(IconData icon, String title, String value, Color color) {
    return Expanded(
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: color, size: 34),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 5),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.deepPurple.shade100,
                      child: const Icon(
                        Icons.table_chart,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Student Marksheet",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Table(
                  border: TableBorder.all(color: Colors.grey.shade300),
                  children: [
                    buildRow("Subject", "Max Marks", "Obtained", true),
                    buildRow("Mathematics", "100", "95", false),
                    buildRow("Science", "100", "90", false),
                    buildRow("English", "100", "88", false),
                    buildRow("Computer", "100", "98", false),
                    buildRow("Hindi", "100", "85", false),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 15),

        Row(
          children: [
            statCard(
              Icons.assignment,
              "Total Marks",
              "456/500",
              Colors.deepPurple,
            ),
            statCard(Icons.percent, "Percentage", "91.2%", Colors.indigo),
            statCard(Icons.star, "Grade", "A+", Colors.orange),
          ],
        ),
      ],
    );
  }
}
