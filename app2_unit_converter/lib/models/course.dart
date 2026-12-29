class Course {
  final String name;
  final int units;
  final String grade;

  const Course({
    required this.name,
    required this.units,
    required this.grade,
  });

  // 5-point grading scale.
  static const points = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };

  int get gradePoint => points[grade] ?? 0;
}