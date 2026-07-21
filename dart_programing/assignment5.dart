import 'dart:io';

class Employee {
  String employeeId = "";
  String employeeName = "";
  String department = "";

  void displayEmployeeInfo() {
    print("Employee ID : $employeeId");
    print("Name        : $employeeName");
    print("Department  : $department");
  }
}

class Payroll extends Employee {
  double basicSalary = 0;
  double hra = 0;
  double da = 0;
  double bonus = 0;

  double calculateGrossSalary() {
    return basicSalary + hra + da + bonus;
  }

  double calculateTax() {
    double gross = calculateGrossSalary();

    if (gross > 80000) {
      return gross * 0.20;
    } else if (gross > 50000) {
      return gross * 0.10;
    } else {
      return 0;
    }
  }

  double calculateNetSalary() {
    return calculateGrossSalary() - calculateTax();
  }

  void displaySalarySlip() {
    print("\n==========================================");
    print("         EMPLOYEE SALARY SLIP");
    print("==========================================");

    displayEmployeeInfo();

    print("");
    print("Basic Salary : ₹${basicSalary.toStringAsFixed(2)}");
    print("HRA          : ₹${hra.toStringAsFixed(2)}");
    print("DA           : ₹${da.toStringAsFixed(2)}");
    print("Bonus        : ₹${bonus.toStringAsFixed(2)}");

    print("");
    print("Gross Salary : ₹${calculateGrossSalary().toStringAsFixed(2)}");
    print("Tax          : ₹${calculateTax().toStringAsFixed(2)}");
    print("Net Salary   : ₹${calculateNetSalary().toStringAsFixed(2)}");

    print("==========================================");
  }
}

class Manager extends Payroll {
  double performanceIncentive = 0;

  @override
  double calculateGrossSalary() {
    return basicSalary + hra + da + bonus + performanceIncentive;
  }
}

void main() {
  Manager employee = Manager();

  print("Enter Employee ID:");
  employee.employeeId = stdin.readLineSync()!;

  print("Enter Employee Name:");
  employee.employeeName = stdin.readLineSync()!;

  print("Enter Department:");
  employee.department = stdin.readLineSync()!;

  print("Enter Basic Salary:");
  employee.basicSalary = double.parse(stdin.readLineSync()!);

  print("Enter HRA:");
  employee.hra = double.parse(stdin.readLineSync()!);

  print("Enter DA:");
  employee.da = double.parse(stdin.readLineSync()!);

  print("Enter Bonus:");
  employee.bonus = double.parse(stdin.readLineSync()!);

  print("Enter Performance Incentive:");
  employee.performanceIncentive = double.parse(stdin.readLineSync()!);

  employee.displaySalarySlip();
}
