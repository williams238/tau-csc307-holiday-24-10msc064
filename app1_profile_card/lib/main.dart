import 'package:flutter/material.dart';

import 'screens/profile_screen.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  bool _isDark = false;

  ThemeData _theme(Brightness brightness) => ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: brightness,
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student ID',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: ProfileScreen(
        isDark: _isDark,
        onThemeChanged: (value) => setState(() => _isDark = value),
      ),
    );
  }
}