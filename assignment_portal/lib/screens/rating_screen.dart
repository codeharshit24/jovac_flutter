import 'package:flutter/material.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int rating = 0;
  final TextEditingController feedbackController = TextEditingController();

  Widget buildStar(int index) {
    return IconButton(
      iconSize: 45,
      onPressed: () {
        setState(() {
          rating = index;
        });
      },
      icon: Icon(
        index <= rating ? Icons.star : Icons.star_border,
        color: Colors.amber,
      ),
    );
  }

  void submitFeedback() {
    if (rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please give a rating first.")),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Thank You!"),
          content: const Text("Your feedback has been submitted successfully."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/",
                  (route) => false,
                );
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rate Assignment")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.star_rate, size: 90, color: Colors.amber),

            const SizedBox(height: 20),

            const Text(
              "Rate Your Experience",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Please rate your assignment submission experience.",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildStar(1),
                buildStar(2),
                buildStar(3),
                buildStar(4),
                buildStar(5),
              ],
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Feedback",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: feedbackController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: "Write your feedback here...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.send),
                        label: const Text(
                          "Submit Feedback",
                          style: TextStyle(fontSize: 18),
                        ),
                        onPressed: submitFeedback,
                      ),
                    ),
                    const SizedBox(height: 25),

                    Card(
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            const ListTile(
                              leading: Icon(
                                Icons.lightbulb,
                                color: Colors.orange,
                              ),
                              title: Text("Suggestion"),
                              subtitle: Text(
                                "Your feedback helps us improve future assignments.",
                              ),
                            ),

                            const Divider(),

                            ListTile(
                              leading: Icon(
                                rating >= 4
                                    ? Icons.sentiment_very_satisfied
                                    : rating >= 2
                                    ? Icons.sentiment_neutral
                                    : Icons.sentiment_dissatisfied,
                                color: rating >= 4
                                    ? Colors.green
                                    : rating >= 2
                                    ? Colors.orange
                                    : Colors.red,
                              ),
                              title: const Text("Current Rating"),
                              subtitle: Text(
                                rating == 0 ? "Not Rated" : "$rating / 5 Stars",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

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
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            "/",
                            (route) => false,
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Thank you for taking the time to rate your experience.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
