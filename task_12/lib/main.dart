import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User Preferences',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const UserPreferencesPage(),
    );
  }
}

class UserPreferencesPage extends StatefulWidget {
  const UserPreferencesPage({super.key});

  @override
  State<UserPreferencesPage> createState() => _UserPreferencesPageState();
}

class _UserPreferencesPageState extends State<UserPreferencesPage> {
  bool notifications = true;
  bool termsAccepted = true;

  String selectedGender = "Female";

  int selectedTheme = 1;

  double fontSize = 20;

  String selectedInterest = "Flutter";

  int currentStep = 1;

  final List<String> interests = [
    "Flutter",
    "AI",
    "Web Development",
    "Game Development",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          "User Preferences",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.more_vert),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------------- Notifications ----------------
            const Text(
              "Enable Notifications",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            SwitchListTile(
              value: notifications,
              activeColor: Colors.deepPurple,
              title: Text(
                notifications
                    ? "Notifications : Enabled"
                    : "Notifications : Disabled",
              ),
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
            ),

            const Divider(height: 40),

            /// ---------------- Theme ----------------
            const Text(
              "Choose Theme",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),
            ToggleButtons(
              borderRadius: BorderRadius.circular(12),
              isSelected: [selectedTheme == 0, selectedTheme == 1],
              selectedColor: Colors.white,
              fillColor: Colors.deepPurple,
              onPressed: (index) {
                setState(() {
                  selectedTheme = index;
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    children: [
                      Icon(Icons.wb_sunny_outlined),
                      SizedBox(width: 8),
                      Text("Light"),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    children: [
                      Icon(Icons.dark_mode),
                      SizedBox(width: 8),
                      Text("Dark"),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              "Selected Mode : ${selectedTheme == 0 ? "Light" : "Dark"}",
              style: const TextStyle(fontSize: 18),
            ),

            const Divider(height: 40),

            const Text(
              "Select Gender",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            RadioListTile<String>(
              title: const Text("Male"),
              value: "Male",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Female"),
              value: "Female",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Other"),
              value: "Other",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),

            Text(
              "Selected Gender : $selectedGender",
              style: const TextStyle(fontSize: 18),
            ),

            const Divider(height: 40),

            CheckboxListTile(
              value: termsAccepted,
              activeColor: Colors.green,
              title: const Text("I accept the Terms & Conditions"),
              subtitle: Text(
                termsAccepted ? "Status : Accepted" : "Status : Not Accepted",
              ),
              onChanged: (value) {
                setState(() {
                  termsAccepted = value!;
                });
              },
            ),

            const Divider(height: 40),

            const Text(
              "Font Size",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),
            Slider(
              value: fontSize,
              min: 10,
              max: 30,
              divisions: 20,
              label: fontSize.toStringAsFixed(0),
              activeColor: Colors.deepPurple,
              onChanged: (value) {
                setState(() {
                  fontSize = value;
                });
              },
            ),

            Center(
              child: Text(
                "Flutter is Awesome!",
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(height: 40),

            const Text(
              "Choose Your Interest",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: interests.map((interest) {
                return ChoiceChip(
                  label: Text(interest),
                  selected: selectedInterest == interest,
                  selectedColor: Colors.deepPurple,
                  labelStyle: TextStyle(
                    color: selectedInterest == interest
                        ? Colors.white
                        : Colors.black,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedInterest = interest;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 12),

            Text(
              "Selected Interest : $selectedInterest",
              style: const TextStyle(fontSize: 18),
            ),

            const Divider(height: 40),

            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                  onPressed: () {
                    setState(() {
                      notifications = true;
                      termsAccepted = true;
                      selectedGender = "Female";
                      selectedTheme = 1;
                      fontSize = 20;
                      selectedInterest = "Flutter";
                      currentStep = 1;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Preferences Reset Successfully"),
                      ),
                    );
                  },
                ),

                ActionChip(
                  backgroundColor: Colors.deepPurple,
                  avatar: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Preferences Saved Successfully!"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ],
            ),

            const Divider(height: 40),

            const Text(
              "Profile Completion",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),
            Stepper(
              currentStep: currentStep,
              physics: const NeverScrollableScrollPhysics(),
              controlsBuilder: (context, details) {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: details.onStepContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                      child: const Text("CONTINUE"),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: details.onStepCancel,
                      child: const Text("CANCEL"),
                    ),
                  ],
                );
              },
              onStepContinue: () {
                if (currentStep < 2) {
                  setState(() {
                    currentStep++;
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Setup Completed Successfully 🎉"),
                    ),
                  );
                }
              },
              onStepCancel: () {
                if (currentStep > 0) {
                  setState(() {
                    currentStep--;
                  });
                }
              },
              steps: const [
                Step(
                  title: Text("Personal Details"),
                  content: Text("Fill in your personal information."),
                  isActive: true,
                ),
                Step(
                  title: Text("Preferences"),
                  content: Text("Choose your app preferences."),
                  isActive: true,
                ),
                Step(
                  title: Text("Finish"),
                  content: Text("Complete the setup."),
                  isActive: true,
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text("CANCEL"),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Preferences Submitted Successfully"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text("CONTINUE"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
