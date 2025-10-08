import 'package:taqreerpro/main.dart';
import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  Color _themeColor;
  double _fontSize;
  bool _isDarkMode;

  ThemeProvider({
    Color themeColor = kPrimaryColor,
    double fontSize = kFontSizeRegular,
    bool isDarkMode = false,
  }) : _themeColor = themeColor,
       _fontSize = fontSize,
       _isDarkMode = isDarkMode;

  // Getters
  Color get themeColor => _themeColor;
  double get fontSize => _fontSize;
  bool get isDarkMode => _isDarkMode;
  
  // Theme mode as string for dropdown
  String get themeMode => _isDarkMode ? 'Dark' : 'Light';

  // Font size as string for dropdown
  String get fontSizeMode {
    if (_fontSize <= kFontSizeSmall) return 'Small';
    if (_fontSize <= kFontSizeRegular) return 'Medium';
    return 'Large';
  }

  // Setters
  void setThemeColor(Color color) {
    _themeColor = color;
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size;
    notifyListeners();
  }

  void setThemeMode(String mode) {
    _isDarkMode = mode == 'Dark';
    notifyListeners();
  }

  void setFontSizeMode(String mode) {
    switch (mode) {
      case 'Small':
        _fontSize = kFontSizeSmall;
        break;
      case 'Medium':
        _fontSize = kFontSizeRegular;
        break;
      case 'Large':
        _fontSize = kFontSizeLarge;
        break;
    }
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Color scheme based on theme mode
  Color get backgroundColor => _isDarkMode ? const Color(0xFF121212) : kBackgroundColor;
  Color get cardColor => _isDarkMode ? const Color(0xFF1E1E1E) : kCardColor;
  Color get textColor => _isDarkMode ? Colors.white : Colors.black87;
  Color get borderColor => _isDarkMode ? const Color(0xFF333333) : kBorderColor;
  Color get surfaceColor => _isDarkMode ? const Color(0xFF2C2C2C) : Colors.grey[100]!;

  // Generate ThemeData based on current settings
  ThemeData get themeData => ThemeData(
        brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        primaryColor: _themeColor,
        scaffoldBackgroundColor: backgroundColor,
        cardColor: cardColor,
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: _fontSize, color: textColor),
          titleLarge: TextStyle(fontSize: _fontSize + 4, color: textColor),
          bodySmall: TextStyle(fontSize: _fontSize - 2, color: textColor),
          titleMedium: TextStyle(fontSize: _fontSize + 2, color: textColor),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _themeColor,
            foregroundColor: _isDarkMode ? Colors.white : kCardColor,
            textStyle: TextStyle(fontSize: _fontSize),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: TextStyle(fontSize: _fontSize, color: textColor),
          ),
        ),
        dropdownMenuTheme: DropdownMenuThemeData(
          textStyle: TextStyle(fontSize: _fontSize, color: textColor),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: _themeColor),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          filled: true,
          fillColor: surfaceColor,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) =>
              states.contains(WidgetState.selected) ? _themeColor : Colors.grey[400]),
          trackColor: WidgetStateProperty.resolveWith((states) =>
              states.contains(WidgetState.selected) ? _themeColor.withOpacity(0.5) : Colors.grey[200]),
        ),
        iconTheme: IconThemeData(color: textColor),
        appBarTheme: AppBarTheme(
          backgroundColor: cardColor,
          foregroundColor: textColor,
          elevation: 0,
        ),
      );
}