import 'package:taqreerpro/Controllers/settingsScreenController.dart';
import 'package:taqreerpro/Controllers/themeProvider.dart';
import 'package:taqreerpro/Controllers/languageProvider.dart';
import 'package:taqreerpro/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      backgroundColor: themeProvider.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
              Container(margin: const EdgeInsets.only(left:20, right: 20, top: 20),
                height: 70,
                padding: EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration( boxShadow: [
                  BoxShadow(
                    color: themeProvider.isDarkMode
                        ? Colors.black.withOpacity(0.3)
                        : Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: Offset(0, 0),
                  ),
                ],
                  color: themeProvider.cardColor,borderRadius: BorderRadius.circular(10),
                  border: Border(bottom: BorderSide(color: themeProvider.borderColor)),
                ),
                child: Row(
                  children: [
                    Text(
                      'Settings',
                      style: TextStyle(
                        color: themeProvider.textColor,
                        fontSize: themeProvider.fontSize + 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      width: 300,
                      height: 40,
                      child: TextField(
                        style: TextStyle(color: themeProvider.textColor, fontSize: themeProvider.fontSize),
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          hintStyle: TextStyle(color: themeProvider.textColor.withOpacity(0.6)),
                          prefixIcon: Icon(
                            Icons.search, 
                            size: themeProvider.fontSize + 4,
                            color: themeProvider.textColor.withOpacity(0.6),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: themeProvider.borderColor),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: themeProvider.borderColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: themeProvider.themeColor),
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                          filled: true,
                          fillColor: themeProvider.surfaceColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Icon(
                      Icons.notifications_outlined, 
                      color: themeProvider.textColor.withOpacity(0.6),
                      size: themeProvider.fontSize + 4,
                    ),
                  ],
                ),
              ),
            // _buildHeader(context),
            Expanded(
              child: LayoutBuilder(
              builder: (context, constraints) {
                // Use a breakpoint for responsiveness, e.g. 900px
                bool isWide = constraints.maxWidth > 900;
                return SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                  isWide
                    ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                        child: Column(
                          children: [
                          _buildAccountSettingsSection(context),
                          const SizedBox(height: 24),
                          _buildSystemPreferencesSection(context),
                          const SizedBox(height: 24),
                          _buildSecuritySettingsSection(context),
                          ],
                        ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                        child: Column(
                          children: [
                          _buildBusinessSettingsSection(context),
                          const SizedBox(height: 24),
                          _buildNotificationSettingsSection(context),
                          const SizedBox(height: 24),
                          _buildAppearanceSettingsSection(context),
                          ],
                        ),
                        ),
                      ],
                      )
                    : Column(
                      children: [
                        _buildAccountSettingsSection(context),
                        const SizedBox(height: 24),
                        _buildSystemPreferencesSection(context),
                        const SizedBox(height: 24),
                        _buildSecuritySettingsSection(context),
                        const SizedBox(height: 24),
                        _buildBusinessSettingsSection(context),
                        const SizedBox(height: 24),
                        _buildNotificationSettingsSection(context),
                        const SizedBox(height: 24),
                        _buildAppearanceSettingsSection(context),
                      ],
                      ),
                  const SizedBox(height: 32),
                  _buildSaveButton(context),
                  ],
                ),
                );
              },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Container(
      padding: const EdgeInsets.all(24),
      color: themeProvider.cardColor,
      child: Row(
        children: [
          Text(
            'Settings',
            style: TextStyle(
              fontSize: kFontSizeXLarge,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          const Spacer(),
          Container(
            width: 300,
            height: 40,
            decoration: BoxDecoration(
              color: themeProvider.surfaceColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: controller.searchController,
              decoration: InputDecoration(
                hintText: 'Search settings...',
                hintStyle: TextStyle(
                  color: themeProvider.textColor.withOpacity(0.6), 
                  fontSize: kFontSizeRegular
                ),
                prefixIcon: Icon(
                  Icons.search, 
                  color: themeProvider.textColor.withOpacity(0.6), 
                  size: kFontSizeMedium
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              style: TextStyle(color: themeProvider.textColor),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
            style: IconButton.styleFrom(
              backgroundColor: themeProvider.surfaceColor,
              foregroundColor: themeProvider.textColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSettingsSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return _buildSection(
      context,
      title: 'Account Settings',
      icon: Icons.person_outline,
      iconColor: themeProvider.themeColor,
      children: [
        _buildTextField(context, 'Full Name', controller.fullNameController),
        const SizedBox(height: 16),
        _buildTextField(context, 'Email Address', controller.emailController),
        const SizedBox(height: 16),
        _buildTextField(context, 'Role', controller.roleController),
      ],
    );
  }

  Widget _buildBusinessSettingsSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return _buildSection(
      context,
      title: 'Business Settings',
      icon: Icons.business_outlined,
      iconColor: themeProvider.themeColor,
      children: [
        _buildTextField(context, 'Business Name', controller.businessNameController),
        const SizedBox(height: 16),
        _buildTextField(context, 'Tax ID', controller.taxIdController),
        const SizedBox(height: 16),
        _buildTextField(context, 'Contact Number', controller.contactNumberController),
      ],
    );
  }

  Widget _buildSystemPreferencesSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return _buildSection(
      context,
      title: languageProvider.translate('settings'),
      icon: Icons.settings_outlined,
      iconColor: themeProvider.themeColor,
      children: [
        _buildDropdown(context, 'Language', controller.selectedLanguage, controller.languages, controller.changeLanguage),
        const SizedBox(height: 16),
        _buildDropdown(context, 'Time Zone', controller.selectedTimeZone, controller.timeZones, controller.changeTimeZone),
        const SizedBox(height: 16),
        _buildDropdown(context, 'Date Format', controller.selectedDateFormat, controller.dateFormats, controller.changeDateFormat),
        const SizedBox(height: 16),
        _buildLanguageToggle(context),
      ],
    );
  }

  Widget _buildLanguageToggle(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          languageProvider.translate('language'),
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => languageProvider.toggleLanguage(),
          icon: Icon(Icons.translate, size: 16),
          label: Text(
            languageProvider.currentLocale.languageCode.toUpperCase(),
            style: TextStyle(fontSize: themeProvider.fontSize - 2),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: themeProvider.themeColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationSettingsSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return _buildSection(
      context,
      title: 'Notification Settings',
      icon: Icons.notifications_outlined,
      iconColor: kWarningColor,
      children: [
        _buildSwitchTile(context, 'Email Notifications', controller.emailNotifications, controller.toggleEmailNotifications),
        const SizedBox(height: 12),
        _buildSwitchTile(context, 'Push Notifications', controller.pushNotifications, controller.togglePushNotifications),
        const SizedBox(height: 12),
        _buildSwitchTile(context, 'SMS Alerts', controller.smsAlerts, controller.toggleSmsAlerts),
        const SizedBox(height: 12),
        _buildSwitchTile(context, 'Order Updates', controller.orderUpdates, controller.toggleOrderUpdates),
      ],
    );
  }

  Widget _buildSecuritySettingsSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return _buildSection(
      context,
      title: 'Security Settings',
      icon: Icons.security_outlined,
      iconColor: kSuccessColor,
      children: [
        _buildTextField(context, 'Current Password', controller.currentPasswordController, isPassword: true),
        const SizedBox(height: 16),
        _buildTextField(context, 'New Password', controller.newPasswordController, isPassword: true),
        const SizedBox(height: 16),
        _buildTextField(context, 'Confirm Password', controller.confirmPasswordController, isPassword: true),
      ],
    );
  }

  Widget _buildAppearanceSettingsSection(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return _buildSection(
      context,
      title: 'Appearance Settings',
      icon: Icons.palette_outlined,
      iconColor: kInfoColor,
      children: [
        _buildDropdown(
          context, 
          'Theme', 
          themeProvider.themeMode, 
          controller.themes, 
          (value) => themeProvider.setThemeMode(value)
        ),
        const SizedBox(height: 16),
        _buildColorSchemeSelector(context),
        const SizedBox(height: 16),
        _buildDropdown(
          context, 
          'Font Size', 
          themeProvider.fontSizeMode, 
          controller.fontSizes, 
          (value) => themeProvider.setFontSizeMode(value)
        ),
        const SizedBox(height: 16),
        _buildThemeToggleButton(context),
      ],
    );
  }

  Widget _buildThemeToggleButton(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Quick Theme Toggle',
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => themeProvider.toggleTheme(),
          icon: Icon(
            themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            size: 16,
          ),
          label: Text(
            themeProvider.isDarkMode ? 'Light Mode' : 'Dark Mode',
            style: TextStyle(fontSize: themeProvider.fontSize - 2),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: themeProvider.themeColor,
            foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
      ],
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: themeProvider.isDarkMode 
              ? Colors.black.withOpacity(0.3) 
              : Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: kFontSizeMedium),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: kFontSizeMedium,
                  fontWeight: FontWeight.w600,
                  color: themeProvider.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context,
    String label,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            color: themeProvider.textColor,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.themeColor),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            filled: true,
            fillColor: themeProvider.surfaceColor,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(
    BuildContext context,
    String label,
    String selectedValue,
    List<String> options,
    Function(String) onChanged,
  ) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedValue,
          dropdownColor: themeProvider.cardColor,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            color: themeProvider.textColor,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: themeProvider.themeColor),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            filled: true,
            fillColor: themeProvider.surfaceColor,
          ),
          items: options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(
                option, 
                style: TextStyle(
                  fontSize: themeProvider.fontSize,
                  color: themeProvider.textColor,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) => onChanged(value!),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(BuildContext context, String title, bool value, Function(bool) onChanged) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: themeProvider.themeColor,
          inactiveThumbColor: themeProvider.textColor.withOpacity(0.4),
          inactiveTrackColor: themeProvider.textColor.withOpacity(0.2),
        ),
      ],
    );
  }

  Widget _buildColorSchemeSelector(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color Scheme',
          style: TextStyle(
            fontSize: themeProvider.fontSize,
            fontWeight: FontWeight.w500,
            color: themeProvider.textColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: controller.colorSchemes.asMap().entries.map((entry) {
            final index = entry.key;
            final color = entry.value;
            final isSelected = controller.selectedColorIndex == index;
            
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () {
                  controller.changeColorIndex(index);
                  themeProvider.setThemeColor(color);
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: themeProvider.textColor, width: 3)
                        : null,
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.5),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    final controller = Provider.of<SettingsScreenController>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Align(
      alignment: Alignment.centerRight,
      child: ElevatedButton(
        onPressed: () => controller.saveSettings(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: themeProvider.themeColor,
          foregroundColor: themeProvider.isDarkMode ? Colors.white : Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          'Save Changes',
          style: TextStyle(
            fontSize: kFontSizeMedium,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}