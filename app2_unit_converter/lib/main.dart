import 'package:flutter/material.dart';

import 'screens/cgpa_tab.dart';
import 'screens/converter_tab.dart';

void main() => runApp(const UtilityApp());

class UtilityApp extends StatelessWidget {
  const UtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Utility',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: _Header(),
          body: TabBarView(
            children: [ConverterTab(), CgpaTab()],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget implements PreferredSizeWidget {
  const _Header();

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Student Utility'),
      bottom: const TabBar(
        tabs: [
          Tab(text: 'Converter'),
          Tab(text: 'CGPA'),
        ],
      ),
    );
  }
}