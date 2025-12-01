import 'package:flutter/material.dart';

class AppTheme {
  // Primary Colors
  static const Color _primaryLight = Color(0xFF2563EB); // Blue 600
  static const Color _primaryDark = Color(0xFF60A5FA);  // Blue 400
  
  // Background Colors
  static const Color _backgroundLight = Color(0xFFF8FAFC); // Slate 50
  static const Color _backgroundDark = Color(0xFF0F172A);  // Slate 900
  
  // Surface Colors
  static const Color _surfaceLight = Colors.white;
  static const Color _surfaceDark = Color(0xFF1E293B); // Slate 800
  
  // Card Colors
  static const Color _cardLight = Colors.white;
  static const Color _cardDark = Color(0xFF1E293B); // Slate 800
  
  // Text Colors
  static const Color _textPrimaryLight = Color(0xFF1E293B);  // Slate 800
  static const Color _textPrimaryDark = Color(0xFFF1F5F9);   // Slate 100
  static const Color _textSecondaryLight = Color(0xFF64748B); // Slate 500
  static const Color _textSecondaryDark = Color(0xFF94A3B8);  // Slate 400

  // ============ LIGHT THEME ============
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: _primaryLight,
    scaffoldBackgroundColor: _backgroundLight,
    
    colorScheme: ColorScheme.light(
      primary: _primaryLight,
      onPrimary: Colors.white,
      secondary: const Color(0xFF0EA5E9), // Sky 500
      onSecondary: Colors.white,
      surface: _surfaceLight,
      onSurface: _textPrimaryLight,
      error: const Color(0xFFDC2626), // Red 600
      onError: Colors.white,
    ),
    
    appBarTheme: AppBarTheme(
      backgroundColor: _primaryLight,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    
    cardTheme: CardThemeData(
      color: _cardLight,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryLight,
        foregroundColor: Colors.white,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _primaryLight,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryLight, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: _primaryLight,
      unselectedItemColor: Colors.grey.shade500,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    
    dividerTheme: DividerThemeData(
      color: Colors.grey.shade200,
      thickness: 1,
    ),
    
    chipTheme: ChipThemeData(
      backgroundColor: Colors.grey.shade100,
      labelStyle: TextStyle(color: _textPrimaryLight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: _textPrimaryLight,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: _textPrimaryLight,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: _textPrimaryLight,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: _textPrimaryLight,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        color: _textPrimaryLight,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: _textSecondaryLight,
        fontSize: 14,
      ),
      labelLarge: TextStyle(
        color: _textPrimaryLight,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  // ============ DARK THEME ============
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: _primaryDark,
    scaffoldBackgroundColor: _backgroundDark,
    
    colorScheme: ColorScheme.dark(
      primary: _primaryDark,
      onPrimary: _backgroundDark,
      secondary: const Color(0xFF38BDF8), // Sky 400
      onSecondary: _backgroundDark,
      surface: _surfaceDark,
      onSurface: _textPrimaryDark,
      error: const Color(0xFFF87171), // Red 400
      onError: _backgroundDark,
    ),
    
    appBarTheme: AppBarTheme(
      backgroundColor: _surfaceDark,
      foregroundColor: _textPrimaryDark,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: _textPrimaryDark,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
      iconTheme: IconThemeData(color: _textPrimaryDark),
    ),
    
    cardTheme: CardThemeData(
      color: _cardDark,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryDark,
        foregroundColor: _backgroundDark,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _primaryDark,
      foregroundColor: _backgroundDark,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF334155), // Slate 700
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade700),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade700),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryDark, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: TextStyle(color: _textSecondaryDark),
      hintStyle: TextStyle(color: _textSecondaryDark),
    ),
    
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _surfaceDark,
      selectedItemColor: _primaryDark,
      unselectedItemColor: Colors.grey.shade500,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    
    dividerTheme: DividerThemeData(
      color: Colors.grey.shade800,
      thickness: 1,
    ),
    
    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFF334155), // Slate 700
      labelStyle: TextStyle(color: _textPrimaryDark),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: _textPrimaryDark,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: _textPrimaryDark,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: _textPrimaryDark,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: _textPrimaryDark,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        color: _textPrimaryDark,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: _textSecondaryDark,
        fontSize: 14,
      ),
      labelLarge: TextStyle(
        color: _textPrimaryDark,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    dialogTheme: DialogThemeData(
      backgroundColor: _surfaceDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _surfaceDark,
      contentTextStyle: TextStyle(color: _textPrimaryDark),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );

  // Gradient cho AppBar (Light)
  static LinearGradient get appBarGradientLight => LinearGradient(
    colors: [
      Colors.blue.shade600,
      Colors.blue.shade700,
    ],
  );

  // Gradient cho AppBar (Dark) 
  static LinearGradient get appBarGradientDark => const LinearGradient(
    colors: [
      Color(0xFF1E293B),
      Color(0xFF0F172A),
    ],
  );
}

