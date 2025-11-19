import 'package:flutter/material.dart';

ColorScheme lightScheme = ColorScheme.fromSeed(seedColor: Colors.blue.shade100);

ColorScheme darkScheme = ColorScheme.fromSeed(seedColor: Colors.blue.shade900);

TextTheme textTheme = TextTheme(
  displayLarge: TextStyle(fontSize: 72),
  displayMedium: TextStyle(fontSize: 60),
  displaySmall: TextStyle(fontSize: 54),
  headlineLarge: TextStyle(fontSize: 48),
  headlineMedium: TextStyle(fontSize: 42),
  headlineSmall: TextStyle(fontSize: 36),
  bodyLarge: TextStyle(fontSize: 32),
  bodyMedium: TextStyle(fontSize: 24),
  bodySmall: TextStyle(fontSize: 18),
);
