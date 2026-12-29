import '../models/course.dart';

const unitOptions = {
  'Temperature': ['°C', '°F'],
  'Length': ['m', 'ft', 'cm'],
  'Weight': ['kg', 'lb'],
};

// Size of each unit in metres or kilograms.
const _factors = {
  'm': 1.0,
  'ft': 0.3048,
  'cm': 0.01,
  'kg': 1.0,
  'lb': 0.45359237,
};

double convert(double value, String from, String to) {
  if (from == to) return value;
  if (from == '°C') return value * 9 / 5 + 32;
  if (from == '°F') return (value - 32) * 5 / 9;
  return value * _factors[from]! / _factors[to]!;
}

double calculateGpa(List<Course> courses) {
  var totalUnits = 0;
  var totalPoints = 0;
  for (final course in courses) {
    totalUnits += course.units;
    totalPoints += course.units * course.gradePoint;
  }
  return totalUnits == 0 ? 0 : totalPoints / totalUnits;
}