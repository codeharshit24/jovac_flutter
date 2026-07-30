import 'package:hive_flutter/hive_flutter.dart';

import '../models/student.dart';

class HiveService {
  static const String boxName = "students";

  static Future<Box<Student>> openBox() async {
    if (!Hive.isBoxOpen(boxName)) {
      return await Hive.openBox<Student>(boxName);
    }

    return Hive.box<Student>(boxName);
  }

  static Future<void> addStudent(Student student) async {
    final box = await openBox();

    await box.add(student);
  }

  static Future<void> updateStudent(
    int index,
    Student student,
  ) async {
    final box = await openBox();

    await box.putAt(index, student);
  }

  static Future<void> deleteStudent(
    int index,
  ) async {
    final box = await openBox();

    await box.deleteAt(index);
  }

  static List<Student> getStudents() {
    final box = Hive.box<Student>(boxName);

    return box.values.toList();
  }
}
