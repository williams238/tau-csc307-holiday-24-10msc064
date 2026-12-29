import 'package:flutter/material.dart';

import '../models/student.dart';
import '../widgets/contact_tile.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Student ID'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    color: colors.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: colors.primary,
                            child: Text(
                              'WE',
                              style: theme.textTheme.headlineMedium
                                  ?.copyWith(color: colors.onPrimary),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            me.name,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(me.matricNo),
                          Text('${me.department}, ${me.level}'),
                          const SizedBox(height: 16),
                          Text(me.bio, textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ContactTile(
                      icon: Icons.email, label: 'Email', value: me.email),
                  ContactTile(
                      icon: Icons.phone, label: 'Phone', value: me.phone),
                  ContactTile(
                      icon: Icons.code, label: 'GitHub', value: me.github),
                  Card(
                    child: SwitchListTile(
                      title: const Text('Dark mode'),
                      secondary: Icon(
                        isDark ? Icons.dark_mode : Icons.light_mode,
                        color: colors.primary,
                      ),
                      value: isDark,
                      onChanged: onThemeChanged,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}