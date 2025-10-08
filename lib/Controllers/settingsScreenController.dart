import 'package:taqreerpro/main.dart';
import 'package:flutter/material.dart';

class SettingsScreenController with ChangeNotifier {
  // Text controllers
  final _searchController = TextEditingController();
  final _fullNameController = TextEditingController(text: 'John Doe');
  final _emailController = TextEditingController(text: 'john.doe@example.com');
  final _roleController = TextEditingController(text: 'Store Manager');
  final _businessNameController = TextEditingController(text: 'BillPro Store');
  final _taxIdController = TextEditingController(text: 'TAX-12345678');
  final _contactNumberController = TextEditingController(text: '+1 (555) 123-4567');
  final _currentPasswordController = TextEditingController(text: '********');
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Dropdown and toggle states
  String _selectedLanguage = 'English (US)';
  String _selectedTimeZone = 'UTC-8 (Pacific Time)';
  String _selectedDateFormat = 'MM/DD/YYYY';
  int _selectedColorIndex = 0;

  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _smsAlerts = true;
  bool _orderUpdates = true;

  // Lists for dropdowns
  final List<String> _languages = [
    'English (US)',
    'English (UK)',
    'Spanish',
    'French',
    'German',
    'Japanese',
    'Chinese',
  ];

  final List<String> _timeZones = [
    'UTC-8 (Pacific Time)',
    'UTC-7 (Mountain Time)',
    'UTC-6 (Central Time)',
    'UTC-5 (Eastern Time)',
    'UTC+0 (GMT)',
    'UTC+1 (CET)',
    'UTC+8 (Asia/Shanghai)',
  ];

  final List<String> _dateFormats = [
    'MM/DD/YYYY',
    'DD/MM/YYYY',
    'YYYY-MM-DD',
    'DD-MM-YYYY',
  ];

  final List<String> _themes = [
    'Light',
    'Dark',
    'System',
  ];

  final List<String> _fontSizes = [
    'Small',
    'Medium',
    'Large',
  ];

  final List<Color> _colorSchemes = [
    kPrimaryColor,
    kInfoColor,
    kErrorColor,
    kSuccessColor,
    kWarningColor,
    kAccentColor,
  ];

  // Getters
  TextEditingController get searchController => _searchController;
  TextEditingController get fullNameController => _fullNameController;
  TextEditingController get emailController => _emailController;
  TextEditingController get roleController => _roleController;
  TextEditingController get businessNameController => _businessNameController;
  TextEditingController get taxIdController => _taxIdController;
  TextEditingController get contactNumberController => _contactNumberController;
  TextEditingController get currentPasswordController => _currentPasswordController;
  TextEditingController get newPasswordController => _newPasswordController;
  TextEditingController get confirmPasswordController => _confirmPasswordController;

  String get selectedLanguage => _selectedLanguage;
  String get selectedTimeZone => _selectedTimeZone;
  String get selectedDateFormat => _selectedDateFormat;
  int get selectedColorIndex => _selectedColorIndex;

  bool get emailNotifications => _emailNotifications;
  bool get pushNotifications => _pushNotifications;
  bool get smsAlerts => _smsAlerts;
  bool get orderUpdates => _orderUpdates;

  List<String> get languages => _languages;
  List<String> get timeZones => _timeZones;
  List<String> get dateFormats => _dateFormats;
  List<String> get themes => _themes;
  List<String> get fontSizes => _fontSizes;
  List<Color> get colorSchemes => _colorSchemes;

  // Methods to update state
  void changeLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void changeTimeZone(String timeZone) {
    _selectedTimeZone = timeZone;
    notifyListeners();
  }

  void changeDateFormat(String dateFormat) {
    _selectedDateFormat = dateFormat;
    notifyListeners();
  }

  void changeColorIndex(int index) {
    _selectedColorIndex = index;
    notifyListeners();
  }

  void toggleEmailNotifications(bool value) {
    _emailNotifications = value;
    notifyListeners();
  }

  void togglePushNotifications(bool value) {
    _pushNotifications = value;
    notifyListeners();
  }

  void toggleSmsAlerts(bool value) {
    _smsAlerts = value;
    notifyListeners();
  }

  void toggleOrderUpdates(bool value) {
    _orderUpdates = value;
    notifyListeners();
  }

  // Save settings (example implementation)
  void saveSettings(BuildContext context) {
    // Add validation or saving logic here (e.g., API calls, local storage)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Settings saved successfully',
          style: TextStyle(fontSize: kFontSizeRegular),
        ),
      ),
    );
    notifyListeners();
  }

  // Dispose controllers
  @override
  void dispose() {
    _searchController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _roleController.dispose();
    _businessNameController.dispose();
    _taxIdController.dispose();
    _contactNumberController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}