import 'package:flutter/material.dart';

void main() {
  runApp(const SettingsApp());
}

class SettingsApp extends StatelessWidget {
  const SettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Settings',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool acceptTerms = false;

  String gender = "Male";

  List<bool> themeSelected = [true, false];

  double fontSize = 18;

  int currentStep = 0;

  final List<String> interests = ["Flutter", "AI", "Web", "Gaming"];

  final Set<String> selectedInterests = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Enable Notifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Switch(
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
            ),

            const Divider(height: 30),

            const Text(
              "Select Theme",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ToggleButtons(
              isSelected: themeSelected,
              borderRadius: BorderRadius.circular(10),
              onPressed: (index) {
                setState(() {
                  for (int i = 0; i < themeSelected.length; i++) {
                    themeSelected[i] = i == index;
                  }
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Light"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Dark"),
                ),
              ],
            ),

            const Divider(height: 30),

            CheckboxListTile(
              value: acceptTerms,
              title: const Text("Accept Terms & Conditions"),
              activeColor: Colors.deepPurple,
              onChanged: (value) {
                setState(() {
                  acceptTerms = value!;
                });
              },
            ),

            const Divider(height: 30),

            const Text(
              "Select Gender",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            RadioListTile<String>(
              title: const Text("Male"),
              value: "Male",
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text("Female"),
              value: "Female",
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            const Divider(height: 30),

            const Text(
              "Font Size",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Slider(
              value: fontSize,
              min: 12,
              max: 40,
              divisions: 14,
              label: fontSize.round().toString(),
              activeColor: Colors.deepPurple,
              onChanged: (value) {
                setState(() {
                  fontSize = value;
                });
              },
            ),

            Center(
              child: Text("Sample Text", style: TextStyle(fontSize: fontSize)),
            ),

            const Divider(height: 30),
            const Text(
              "Choose Your Interests",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: interests.map((interest) {
                return ChoiceChip(
                  label: Text(interest),
                  selected: selectedInterests.contains(interest),
                  selectedColor: Colors.deepPurple,
                  labelStyle: TextStyle(
                    color: selectedInterests.contains(interest)
                        ? Colors.white
                        : Colors.black,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedInterests.add(interest);
                      } else {
                        selectedInterests.remove(interest);
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.save, color: Colors.white),
                  backgroundColor: Colors.deepPurple,
                  label: const Text(
                    "Save",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Settings Saved Successfully"),
                      ),
                    );
                  },
                ),

                ActionChip(
                  avatar: const Icon(Icons.refresh, color: Colors.white),
                  backgroundColor: Colors.red,
                  label: const Text(
                    "Reset",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    setState(() {
                      notifications = true;
                      acceptTerms = false;
                      gender = "Male";
                      themeSelected = [true, false];
                      fontSize = 18;
                      selectedInterests.clear();
                      currentStep = 0;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Settings Reset")),
                    );
                  },
                ),
              ],
            ),

            const Divider(height: 35),

            const Text(
              "Setup Progress",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Stepper(
              currentStep: currentStep,
              onStepContinue: () {
                if (currentStep < 2) {
                  setState(() {
                    currentStep++;
                  });
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Setup Completed 🎉")),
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
                  title: Text("Profile"),
                  content: Text("Complete your profile"),
                ),
                Step(
                  title: Text("Preferences"),
                  content: Text("Choose your preferences"),
                ),
                Step(title: Text("Finish"), content: Text("Complete setup")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
