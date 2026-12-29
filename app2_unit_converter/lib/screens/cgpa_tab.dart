import 'package:flutter/material.dart';

import '../logic/calculations.dart';
import '../models/course.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _units = TextEditingController();
  final List<Course> _courses = [];
  String _grade = 'A';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _name.dispose();
    _units.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(Course(
        name: _name.text.trim(),
        units: int.parse(_units.text.trim()),
        grade: _grade,
      ));
    });
    _name.clear();
    _units.clear();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Course code',
                    border: OutlineInputBorder(),
                  ),
                  validator: (text) => (text ?? '').trim().isEmpty
                      ? 'Enter the course code'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _units,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Credit units',
                    border: OutlineInputBorder(),
                  ),
                  validator: (text) {
                    final units = int.tryParse((text ?? '').trim());
                    return units == null || units < 1 || units > 12
                        ? 'Enter a whole number from 1 to 12'
                        : null;
                  },
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    for (final grade in Course.points.keys)
                      ButtonSegment(value: grade, label: Text(grade)),
                  ],
                  selected: {_grade},
                  onSelectionChanged: (set) =>
                      setState(() => _grade = set.first),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _addCourse,
                  child: const Text('Add course'),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'GPA: ${calculateGpa(_courses).toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ),
                for (final course in _courses)
                  Card(
                    child: ListTile(
                      title: Text(course.name),
                      subtitle: Text(
                          '${course.units} units, grade ${course.grade}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () =>
                            setState(() => _courses.remove(course)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}