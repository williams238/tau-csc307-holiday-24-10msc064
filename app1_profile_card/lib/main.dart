import 'package:flutter/material.dart';

import 'screens/profile_screen.dart';
import 'theme.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF283593);
    return MaterialApp(
      title: 'Student ID',
      debugShowCheckedModeBanner: false,
      theme: appTheme(seed),
      darkTheme: appTheme(seed, Brightness.dark),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: ProfileScreen(
        isDark: _isDark,
        onThemeChanged: (value) => setState(() => _isDark = value),
      ),
    );
  }
}