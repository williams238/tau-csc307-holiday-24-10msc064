import 'package:flutter/material.dart';

import '../models/transaction.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _all = [];
  String _filter = 'All';

  double _total(bool income) => _all
      .where((t) => t.isIncome == income)
      .fold(0.0, (sum, t) => sum + t.amount);

  List<Transaction> get _visible => _all.where((t) {
        if (_filter == 'All') return true;
        if (_filter == 'Income') return t.isIncome;
        if (_filter == 'Expense') return !t.isIncome;
        return t.category == _filter;
      }).toList();

  Future<void> _add() async {
    final created = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (created != null) setState(() => _all.insert(0, created));
  }

  void _delete(Transaction item) {
    final index = _all.indexOf(item);
    setState(() => _all.removeAt(index));
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${item.title} deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(
            () => _all.insert(index.clamp(0, _all.length), item),
          ),
        ),
      ),
    );
  }

  Widget _summary(String label, double amount, Color color) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(
          '₦${amount.toStringAsFixed(2)}',
          style: TextStyle(
              color: color, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final income = _total(true);
    final expenses = _total(false);
    final items = _visible;

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
            itemCount: items.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _summary('Total income', income, Colors.green),
                    _summary('Total expenses', expenses, Colors.red),
                    _summary('Balance', income - expenses, Colors.indigo),
                    DropdownButton<String>(
                      value: _filter,
                      isExpanded: true,
                      items: [
                        for (final name in [
                          'All',
                          'Income',
                          'Expense',
                          ...expenseCategories,
                        ])
                          DropdownMenuItem(value: name, child: Text(name)),
                      ],
                      onChanged: (name) => setState(() => _filter = name!),
                    ),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(32),
                        child: Text('No transactions to show',
                            textAlign: TextAlign.center),
                      ),
                  ],
                );
              }
              final item = items[i - 1];
              return Dismissible(
                key: ValueKey(item.id),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                direction: DismissDirection.endToStart,
                onDismissed: (_) => _delete(item),
                child: Card(
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: Text(
                        '${item.category} • ${item.date.day}/${item.date.month}/${item.date.year}'),
                    trailing: Text(
                      '${item.isIncome ? '+' : '-'}₦${item.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                          color: item.isIncome ? Colors.green : Colors.red),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}