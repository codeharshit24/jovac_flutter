import 'dart:convert';

class StudentModel {
  String name;
  String rollNo;
  String email;
  String mobile;
  String branch;
  String cgpa;
  bool interested;

  StudentModel({
    required this.name,
    required this.rollNo,
    required this.email,
    required this.mobile,
    required this.branch,
    required this.cgpa,
    required this.interested,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'rollNo': rollNo,
      'email': email,
      'mobile': mobile,
      'branch': branch,
      'cgpa': cgpa,
      'interested': interested,
    };
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      name: map['name'] ?? '',
      rollNo: map['rollNo'] ?? '',
      email: map['email'] ?? '',
      mobile: map['mobile'] ?? '',
      branch: map['branch'] ?? '',
      cgpa: map['cgpa'] ?? '',
      interested: map['interested'] ?? false,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory StudentModel.fromJson(String source) =>
      StudentModel.fromMap(jsonDecode(source));
}
