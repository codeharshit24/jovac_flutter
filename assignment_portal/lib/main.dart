import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/submission_screen.dart';
import 'screens/uploading_screen.dart';
import 'screens/success_screen.dart';
import 'screens/rating_screen.dart';
import 'screens/guideline_screen.dart';
import 'screens/webview_screen.dart';
import 'screens/tooltip_demo_screen.dart';

void main() {
  runApp(const StudentAssignmentPortal());
}

class StudentAssignmentPortal extends StatelessWidget {
  const StudentAssignmentPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Assignment Portal',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey.shade100,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        cardTheme: CardThemeData(
          elevation: 5,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),

      initialRoute: "/",

      routes: {
        "/": (context) => const HomeScreen(),
        "/submit": (context) => const SubmissionScreen(),
        "/uploading": (context) => const UploadingScreen(),
        "/success": (context) => const SuccessScreen(),
        "/rating": (context) => const RatingScreen(),
        "/guidelines": (context) => const GuidelineScreen(),
        "/docs": (context) => const WebViewScreen(),
        "/tooltip": (context) => const TooltipDemoScreen(),
      },
    );
  }
}
