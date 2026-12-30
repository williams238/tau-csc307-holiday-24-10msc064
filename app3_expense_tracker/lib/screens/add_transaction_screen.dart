import 'package:flutter/material.dart';

import '../models/transaction.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _amount = TextEditingController();
  bool _isIncome = false;
  String _category = expenseCategories.first;
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Transaction(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        amount: double.parse(_amount.text.trim()),
        category: _isIncome ? 'Income' : _category,
        date: _date,
        isIncome: _isIncome,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('Expense')),
                      ButtonSegment(value: true, label: Text('Income')),
                    ],
                    selected: {_isIncome},
                    onSelectionChanged: (set) =>
                        setState(() => _isIncome = set.first),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _title,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (text) =>
                        (text ?? '').trim().isEmpty ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _amount,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Amount (₦)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (text) {
                      final value = double.tryParse((text ?? '').trim());
                      return value == null || !value.isFinite || value <= 0
                          ? 'Enter an amount above 0'
                          : null;
                    },
                  ),
                  const SizedBox(height: 12),
                  if (!_isIncome)
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final name in expenseCategories)
                          ChoiceChip(
                            label: Text(name),
                            selected: _category == name,
                            onSelected: (_) =>
                                setState(() => _category = name),
                          ),
                      ],
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                        '${_date.day}/${_date.month}/${_date.year}'),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: _save, child: const Text('Save')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}