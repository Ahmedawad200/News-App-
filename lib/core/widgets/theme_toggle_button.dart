import 'package:flutter/material.dart';

import '../theme/theme_controller.dart';

/// زرار تبديل دارك/وايت. حطه في AppBar actions.
class ThemeToggleButton extends StatelessWidget {
  final ThemeController controller;
  const ThemeToggleButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (_, _) {
        final dark = Theme.of(context).brightness == Brightness.dark;
        return IconButton(
          tooltip: dark ? 'Light mode' : 'Dark mode',
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          onPressed: controller.toggle,
        );
      },
    );
  }
}
