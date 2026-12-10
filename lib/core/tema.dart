import 'package:flutter/material.dart';

const forest = Color(0xFF052C23);
const emerald = Color(0xFF0F4837);
const mint = Color(0xFFD5F4DF);
const ink = Color(0xFF073E2C);
const lime = Color(0xFFB9F27E);
const muted = Color(0xFFB4D3C2);
ThemeData temaJajanji() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme:
          ColorScheme.fromSeed(seedColor: lime, brightness: Brightness.dark),
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0),
      navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: forest, indicatorColor: emerald),
      inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF0FBF2),
          labelStyle: const TextStyle(color: ink),
          hintStyle: const TextStyle(color: Color(0xFF527363)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: const BorderSide(color: Color(0xFFB5D9C1)))),
    );
