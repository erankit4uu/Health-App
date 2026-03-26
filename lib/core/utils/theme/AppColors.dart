import 'package:flutter/material.dart';

// --- Color Constants ---
const onPrimary = Color(0xFFFFFFFF);
const primaryContainer = Color(0xFFEADDFF);
const onPrimaryContainer = Color(0xFF21005D);
const secondary = Color(0xFF625B71);
const tertiary = Color(0xFF7D5260);
const error = Color(0xFFB3261E);
const background = Color(0xFFFEF7FF);
const surface = Color(0xFFF7F2FA);
const surfaceVariant = Color(0xFFE7E0EC);
const outline = Color(0xFF79747E);
const primary =  Color(0xFF6750A4);

// --- Usage Example in ThemeData ---
ThemeData myTheme = ThemeData(
  colorScheme: const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF6750A4), // Example primary
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: Colors.white,
    error: error,
    onError: Colors.white,
    surface: surface,
    onSurface: Color(0xFF1C1B1F),
    surfaceVariant: surfaceVariant,
    outline: outline,
  ),
);