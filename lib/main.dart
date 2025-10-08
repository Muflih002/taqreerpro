// NOTE (added): Troubleshooting "npm : The term 'npm' is not recognized..."
// - This project is a Flutter (Dart) app. To add Firebase packages to Flutter you MUST use Dart/Flutter package manager (pub), not npm.
//   Example:
//     flutter pub add firebase_core
//     flutter pub add firebase_auth
//     flutter pub get
// - 'npm' is part of Node.js. If you intended to use the JavaScript Firebase SDK or Firebase CLI, install Node.js first:
//     Download installer: https://nodejs.org/
//     or on Windows: winget install OpenJS.NodeJS.LTS  (or choco install nodejs-lts)
//     Verify: node -v && npm -v
//     Then install JS/CLI packages:
//       npm install firebase          # JS SDK
//       npm install -g firebase-tools # Firebase CLI
// - If you need the FlutterFire CLI (generates firebase_options.dart) it uses npm; install Node.js then:
//       dart pub global activate flutterfire_cli
//       flutterfire configure
import 'package:taqreerpro/Controllers/dashboardScreenController.dart';
import 'package:taqreerpro/Controllers/settingsScreenController.dart';
import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/Controllers/languageProvider.dart';
import 'package:taqreerpro/View/BillingScreen/billingScreen.dart';
import 'package:taqreerpro/View/CustomersScreen/customersScreen.dart';
import 'package:taqreerpro/View/DashboardScreeen/dashboardScreen.dart';
import 'package:taqreerpro/View/ProductScreen/addProductScreen.dart';
import 'package:taqreerpro/View/ProductScreen/productScreen.dart';
import 'package:taqreerpro/View/SettingsScreen/settingsScreen.dart';
import 'package:taqreerpro/database/database_helper.dart';
import 'package:taqreerpro/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
// Add these imports for desktop window size control (avoid dart:io on web)
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:window_size/window_size.dart';

Future<void> main() async {
  // Initialize Flutter binding
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyDVPSPSuu-sIm1F4R8xsm6JbR1SrneLrnk',
      appId: '1:953724990829:web:47a9e1a4f1a5603345d664',
      messagingSenderId: '953724990829',
      projectId: 'taqreerpro',
    ),
  );
  // // Initialize database for different platforms
  // // Set window size only for desktop platforms (safe for web)
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    try {
      setWindowMinSize(const Size(900, 900));
    } catch (_) {
      // window_size may not be supported in some environments — ignore
    }
  }

  // // Initialize in-memory helper (no-op but kept for compatibility)
  // try {
  //   final dbHelper = DatabaseHelper();
  //   await dbHelper.initializeDatabase();
  // } catch (e) {
  //   print('Database helper initialization error: $e');
  // }

  runApp(const BillProApp());
}

class BillProApp extends StatelessWidget {
  const BillProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => Dashboardscreencontroller(),
        ),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => SettingsScreenController()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
      ],
      child: Consumer2<ThemeProvider, LanguageProvider>(
        builder: (context, themeProvider, languageProvider, _) {
          return MaterialApp(
            title: 'BillPro',
            theme: themeProvider.themeData,
            locale: languageProvider.currentLocale,
            // Add support for RTL layout in Arabic
            builder: (context, child) {
              return Directionality(
                textDirection:
                    languageProvider.currentLocale.languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: child!,
              );
            },
            home: const SplashScreenWrapper(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

// Add this widget to handle splash logic
class SplashScreenWrapper extends StatefulWidget {
  const SplashScreenWrapper({super.key});
  @override
  State<SplashScreenWrapper> createState() => _SplashScreenWrapperState();
}

class _SplashScreenWrapperState extends State<SplashScreenWrapper> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
      return SplashScreen(
        backgroundColor: themeProvider.backgroundColor,
        textColor: themeProvider.themeColor,
        // logoAsset: 'assets/logo.png', // Uncomment if you have a logo asset
      );
    }
    return BillProHomePage();
  }
}

class BillProHomePage extends StatefulWidget {
  const BillProHomePage({super.key});

  @override
  _BillProHomePageState createState() => _BillProHomePageState();
}

class _BillProHomePageState extends State<BillProHomePage> {
  String selectedScreen = 'Billing';

  @override
  Widget build(BuildContext context) {
    //  Product ?product;
    return Consumer2<ThemeProvider, Dashboardscreencontroller>(
      builder: (context, themeProvider, dashboardProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: Row(
            children: [
              _buildSidebar(themeProvider),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: 900, // set your minimum width
                        minHeight: 600, // set your minimum height
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child:
                                selectedScreen == 'Products' &&
                                    dashboardProvider.addProductButtonClicked ==
                                        true
                                ? AddProductScreen()
                                // :
                                // selectedScreen=='Products'&&dashboardProvider.editProductButtonClicked==true
                                //   ?
                                //   EditProductScreen(product: Product(id: '1', name: '', sku: '', price: 0, stock: 0, category: 'Books'),)
                                : _buildMainContent(themeProvider),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMainContent(ThemeProvider themeProvider) {
    switch (selectedScreen) {
      case 'Dashboard':
        return DashboardScreen();
      case 'Billing':
        return BillingScreen();

      case 'Products':
        return ProductsListScreen();
      case 'Customers':
        return CustomersScreen();
      case 'Settings':
        return SettingsScreen();
      default:
        return Center(
          child: Text(
            'Unknown',
            style: TextStyle(
              fontSize: themeProvider.fontSize + 8,
              color: themeProvider.textColor,
            ),
          ),
        );
    }
  }

  Widget _buildSidebar(ThemeProvider themeProvider) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Container(
          width: 180,
          color: themeProvider.cardColor,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    Icon(
                      Icons.shopping_cart,
                      color: themeProvider.themeColor,
                      size: 24,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Taqreer Pro',
                      style: TextStyle(
                        fontSize: themeProvider.fontSize + 4,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.themeColor,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    _buildSidebarItem(
                      Icons.dashboard,
                      languageProvider.translate('Dashboard'),
                      themeProvider,
                    ),
                    _buildSidebarItem(
                      Icons.receipt_long,
                      languageProvider.translate('Billing'),
                      themeProvider,
                    ),
                    _buildSidebarItem(
                      Icons.inventory,
                      languageProvider.translate('Products'),
                      themeProvider,
                    ),
                    _buildSidebarItem(
                      Icons.people,
                      languageProvider.translate('Customers'),
                      themeProvider,
                    ),
                    _buildSidebarItem(
                      Icons.settings,
                      languageProvider.translate('Settings'),
                      themeProvider,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: themeProvider.surfaceColor,
                      child: Icon(
                        Icons.person,
                        size: 18,
                        color: themeProvider.textColor.withOpacity(0.7),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            languageProvider.translate('John Doe'),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: themeProvider.fontSize,
                              color: themeProvider.textColor,
                            ),
                          ),
                          Text(
                            languageProvider.translate('Store Manager'),
                            style: TextStyle(
                              color: themeProvider.textColor.withOpacity(0.7),
                              fontSize: themeProvider.fontSize - 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebarItem(
    IconData icon,
    String title,
    ThemeProvider themeProvider,
  ) {
    final bool isActive = selectedScreen == title;
    return Container(
      height: 40,
      margin: EdgeInsets.only(bottom: 4),
      decoration: isActive
          ? BoxDecoration(
              color: themeProvider.themeColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: themeProvider.themeColor.withOpacity(0.8),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: themeProvider.themeColor.withOpacity(0.15),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            )
          : null,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          setState(() {
            selectedScreen = title;
          });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive
                    ? Colors.white
                    : themeProvider.textColor.withOpacity(0.7),
                size: 20,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: isActive
                        ? Colors.white
                        : themeProvider.textColor.withOpacity(0.8),
                    fontSize: themeProvider.fontSize,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Theme color constants
const kPrimaryColor = Color(0xFF1976D2);
const kAccentColor = Color(0xFF2196F3);
const kBackgroundColor = Color(0xFFF8F9FA);
const kCardColor = Color(0xFFFFFFFF);
const kBorderColor = Color(0xFFE0E0E0);
const kSuccessColor = Color(0xFF43A047);
const kWarningColor = Color(0xFFFFA000);
const kErrorColor = Color(0xFFD32F2F);
const kInfoColor = Color(0xFF0288D1);

/// Font size constants
const double kFontSizeSmall = 12.0;
const double kFontSizeRegular = 14.0;
const double kFontSizeMedium = 16.0;
const double kFontSizeLarge = 18.0;
const double kFontSizeXLarge = 24.0;
const double kFontSizeXXLarge = 28.0;
