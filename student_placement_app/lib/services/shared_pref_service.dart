import 'package:shared_preferences/shared_preferences.dart';

import '../models/student_model.dart';

class SharedPrefService {
  static const String studentKey = "student_data";

  // Save Student Data
  static Future<void> saveStudent(StudentModel student) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(studentKey, student.toJson());
  }

  // Load Student Data
  static Future<StudentModel?> getStudent() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(studentKey);

    if (data == null) {
      return null;
    }

    return StudentModel.fromJson(data);
  }

  // Delete Student Data
  static Future<void> deleteStudent() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(studentKey);
  }

  // Check if Data Exists
  static Future<bool> hasData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(studentKey);
  }
}
