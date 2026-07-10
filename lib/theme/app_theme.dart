// theme/app_theme.dart
import 'dart:ui';
import 'package:flutter/material.dart';

class AppTheme {
  static const Color bg1 = Color(0xFF2B1F1A);
  static const Color bg2 = Color(0xFF0F0B09);
  static const Color glass = Color(0xFF2B231D);
  static const Color gold = Color(0xFFD6B78A);
  static const Color wood = Color(0xFFA8835F);
  static const Color text = Color(0xFFF5EEE6);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bg2,
      colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: text,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: wood,
          foregroundColor: text,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: gold,
          side: BorderSide(color: text.withOpacity(.18)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: text.withOpacity(.07),
        hintStyle: TextStyle(color: text.withOpacity(.55)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: text.withOpacity(.14)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: text.withOpacity(.14)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: gold.withOpacity(.9), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: glass,
        selectedItemColor: gold,
        unselectedItemColor: text.withOpacity(.6),
      ),
    );
  }

  static Widget background({required Widget child}) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.7, -0.2),
          radius: 1.2,
          colors: [Color(0xFFBFA98E), Color(0xFF2B1F1A), Color(0xFF0F0B09)],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: child,
    );
  }

  static Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: glass.withOpacity(.55),
            border: Border.all(color: text.withOpacity(.18), width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}