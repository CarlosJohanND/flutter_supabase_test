import 'package:flutter/material.dart';
import 'package:flutter_supabase_test/providers/theme_provider.dart';

class AppFooter extends StatelessWidget {
  final ThemeProvider themeProvider;

  const AppFooter({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = themeProvider.themeMode == ThemeMode.dark;

    return Material(
      color: theme.colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 8,
              children: [
                Text(
                  'Prueba Flutter Supabase',
                  style: theme.textTheme.titleMedium,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.light_mode_outlined,
                      color: theme.colorScheme.onSurface,
                    ),
                    Switch(
                      value: isDark,
                      onChanged: (value) {
                        themeProvider.setThemeMode(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                    Icon(
                      Icons.dark_mode_outlined,
                      color: theme.colorScheme.onSurface,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
