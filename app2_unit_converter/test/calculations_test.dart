import 'package:app2_unit_converter/logic/calculations.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts Celsius to Fahrenheit', () {
    expect(convert(100, '°C', '°F'), 212);
  });

  test('converts feet to metres', () {
    expect(convert(10, 'ft', 'm'), closeTo(3.048, 0.001));
  });

  test('calculates GPA from units and grades', () {
    const courses = [
      Course(name: 'CSC301', units: 3, grade: 'A'),
      Course(name: 'CSC307', units: 2, grade: 'C'),
    ];
    expect(calculateGpa(courses), closeTo(4.2, 0.001));
  });

  test('gives zero GPA when there are no courses', () {
    expect(calculateGpa([]), 0);
  });
}