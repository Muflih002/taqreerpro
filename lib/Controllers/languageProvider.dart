import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  Locale _currentLocale = const Locale('en');
  
  Locale get currentLocale => _currentLocale;

  final Map<String, Map<String, String>> _localizedStrings = {
    'en': {
      'dashboard': 'Dashboard',
      'billing': 'Billing',
      'products': 'Products',
      'customers': 'Customers',
      'settings': 'Settings',
      'search': 'Search...',
      'addProduct': 'Add Product',
      'addCustomer': 'Add Customer',
      'darkMode': 'Dark Mode',
      'lightMode': 'Light Mode',
      'language': 'Language',
      // Add more strings as needed
    },
    'ar': {
      'dashboard': 'لوحة القيادة',
      'billing': 'الفواتير',
      'products': 'المنتجات',
      'customers': 'العملاء',
      'settings': 'الإعدادات',
      'search': 'بحث...',
      'addProduct': 'إضافة منتج',
      'addCustomer': 'إضافة عميل',
      'darkMode': 'الوضع الداكن',
      'lightMode': 'الوضع الفاتح',
      'language': 'اللغة',
      // Add more strings as needed
    },
  };

  final Map<String, Map<String, String>> _translations = {
    'en': {
      // Sidebar items
      'Dashboard': 'Dashboard',
      'Billing': 'Billing',
      'Products': 'Products',
      'Customers': 'Customers',
      'Settings': 'Settings',
      'Store Manager': 'Store Manager',
      // Settings sections
      'Account Settings': 'Account Settings',
      'Business Settings': 'Business Settings',
      'System Preferences': 'System Preferences',
      'Security Settings': 'Security Settings',
      'Notification Settings': 'Notification Settings',
      'Appearance Settings': 'Appearance Settings',
      // Account fields
      'Full Name': 'Full Name',
      'Email Address': 'Email Address',
      'Role': 'Role',
      // Business fields
      'Business Name': 'Business Name',
      'Tax ID': 'Tax ID',
      'Contact Number': 'Contact Number',
      // System fields
      'Language': 'Language',
      'Time Zone': 'Time Zone',
      'Date Format': 'Date Format',
      // Security fields
      'Current Password': 'Current Password',
      'New Password': 'New Password',
      'Confirm Password': 'Confirm Password',
      // Notification fields
      'Email Notifications': 'Email Notifications',
      'Push Notifications': 'Push Notifications',
      'SMS Alerts': 'SMS Alerts',
      'Order Updates': 'Order Updates',
      // Appearance fields
      'Theme': 'Theme',
      'Color Scheme': 'Color Scheme',
      'Font Size': 'Font Size',
      'Quick Theme Toggle': 'Quick Theme Toggle',
      'Light Mode': 'Light Mode',
      'Dark Mode': 'Dark Mode',
      // Buttons
      'Save Changes': 'Save Changes',
      'Search settings...': 'Search settings...',
      'Loading...': 'Loading...',
      // App name
      'Taqreer Pro': 'Taqreer Pro',
      'Professional Billing Solution': 'Professional Billing Solution',
    },
    'ar': {
      // Sidebar items
      'Dashboard': 'لوحة التحكم',
      'Billing': 'الفواتير',
      'Products': 'المنتجات',
      'Customers': 'العملاء',
      'Settings': 'الإعدادات',
      'Store Manager': 'مدير المتجر',
      // Settings sections
      'Account Settings': 'إعدادات الحساب',
      'Business Settings': 'إعدادات الأعمال',
      'System Preferences': 'تفضيلات النظام',
      'Security Settings': 'إعدادات الأمان',
      'Notification Settings': 'إعدادات الإشعارات',
      'Appearance Settings': 'إعدادات المظهر',
      // Account fields
      'Full Name': 'الاسم الكامل',
      'Email Address': 'البريد الإلكتروني',
      'Role': 'الدور الوظيفي',
      // Business fields
      'Business Name': 'اسم الشركة',
      'Tax ID': 'الرقم الضريبي',
      'Contact Number': 'رقم الاتصال',
      // System fields
      'Language': 'اللغة',
      'Time Zone': 'المنطقة الزمنية',
      'Date Format': 'تنسيق التاريخ',
      // Security fields
      'Current Password': 'كلمة المرور الحالية',
      'New Password': 'كلمة المرور الجديدة',
      'Confirm Password': 'تأكيد كلمة المرور',
      // Notification fields
      'Email Notifications': 'إشعارات البريد الإلكتروني',
      'Push Notifications': 'الإشعارات الفورية',
      'SMS Alerts': 'تنبيهات الرسائل القصيرة',
      'Order Updates': 'تحديثات الطلبات',
      // Appearance fields
      'Theme': 'السمة',
      'Color Scheme': 'نظام الألوان',
      'Font Size': 'حجم الخط',
      'Quick Theme Toggle': 'تبديل السمة السريع',
      'Light Mode': 'الوضع النهاري',
      'Dark Mode': 'الوضع الليلي',
      // Buttons
      'Save Changes': 'حفظ التغييرات',
      'Search settings...': 'البحث في الإعدادات...',
      'Loading...': 'جارٍ التحميل...',
      // App name
      'Taqreer Pro': 'تقرير برو',
      'Professional Billing Solution': 'حل الفواتير المهني',
    },
  };

  String translate(String key) {
    return _translations[currentLocale.languageCode]?[key] ?? key;
  }

  void toggleLanguage() {
    _currentLocale = _currentLocale.languageCode == 'en' 
        ? const Locale('ar') 
        : const Locale('en');
    notifyListeners();
  }

  void setLanguage(String languageCode) {
    _currentLocale = Locale(languageCode);
    notifyListeners();
  }
}
