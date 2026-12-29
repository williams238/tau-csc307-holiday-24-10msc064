import 'package:flutter/material.dart';

import '../logic/calculations.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _input = TextEditingController();
  String _category = 'Temperature';
  String _from = '°C';
  String _to = '°F';
  String _result = '';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _changeCategory(String category) {
    setState(() {
      _category = category;
      _from = unitOptions[category]![0];
      _to = unitOptions[category]![1];
      _result = '';
    });
  }

  String? _validate(String? text) {
    final value = double.tryParse(text?.trim() ?? '');
    if (value == null || !value.isFinite) return 'Enter a number';
    if (_category != 'Temperature' && value < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) {
      setState(() => _result = '');
      return;
    }
    final value = double.parse(_input.text.trim());
    final answer = convert(value, _from, _to);
    setState(() => _result = '${answer.toStringAsFixed(2)} $_to');
  }

  Widget _unitPicker(String value, ValueChanged<String> onChanged) {
    return DropdownButton<String>(
      value: value,
      items: [
        for (final unit in unitOptions[_category]!)
          DropdownMenuItem(value: unit, child: Text(unit)),
      ],
      onChanged: (unit) => setState(() {
        onChanged(unit!);
        _result = '';
      }),
    );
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
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    for (final name in unitOptions.keys)
                      ButtonSegment(value: name, label: Text(name)),
                  ],
                  selected: {_category},
                  onSelectionChanged: (set) => _changeCategory(set.first),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _input,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true, signed: true),
                  decoration: const InputDecoration(
                    labelText: 'Value',
                    border: OutlineInputBorder(),
                  ),
                  validator: _validate,
                  onChanged: (_) => setState(() => _result = ''),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _unitPicker(_from, (unit) => _from = unit),
                    const Icon(Icons.arrow_forward),
                    _unitPicker(_to, (unit) => _to = unit),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _calculate,
                  child: const Text('Convert'),
                ),
                const SizedBox(height: 24),
                Text(
                  _result,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}