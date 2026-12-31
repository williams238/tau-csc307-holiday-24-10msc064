import 'package:flutter/material.dart';

import 'screens/cgpa_tab.dart';
import 'screens/converter_tab.dart';
import 'theme.dart';

void main() => runApp(const UtilityApp());

class UtilityApp extends StatelessWidget {
  const UtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Utility',
      debugShowCheckedModeBanner: false,
      theme: appTheme(const Color(0xFF00695C)),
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
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 72);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Smart Unit & CGPA'),
      bottom: const TabBar(
        tabs: [
          Tab(icon: Icon(Icons.swap_horiz), text: 'Converter'),
          Tab(icon: Icon(Icons.school), text: 'CGPA'),
        ],
      ),
    );
  }
}