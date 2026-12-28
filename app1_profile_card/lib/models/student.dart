class Student {
  final String name, matricNo, department, level, bio;
  final String email, phone, github;

  const Student({
    required this.name,
    required this.matricNo,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
  });
}

const me = Student(
  name: 'Williams Pelumi Emmanuel',
  matricNo: '24/10MSC064',
  department: 'Computer Science',
  level: '300 Level',
  bio: 'Computer Science student who enjoys building web and mobile apps.',
  email: 'williamspelumi337@gmail.com',
  phone: '+2349065868319',
  github: 'williams238',
);