import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import '../services/sqlite_service.dart';
import '../services/localization_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  final String username;

  const SettingsScreen({Key? key, required this.username}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  String _selectedLanguage = 'en';
  bool _autoScanEnabled = true;
  bool _saveHistory = true;
  String _selectedTheme = 'light';
  final SQLiteService _sqliteService = SQLiteService();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final user = await _sqliteService.getUser(widget.username);
    
    setState(() {
      _selectedLanguage = user?.language ?? 'en';
      _notificationsEnabled = prefs.getBool('notifications_enabled') ?? true;
      _darkMode = prefs.getBool('dark_mode') ?? false;
      _autoScanEnabled = prefs.getBool('auto_scan') ?? true;
      _saveHistory = prefs.getBool('save_history') ?? true;
      _selectedTheme = prefs.getString('theme') ?? 'light';
    });
  }

  Future<void> _updateLanguage(String language) async {
    await _sqliteService.updateLanguage(widget.username, language);
    setState(() => _selectedLanguage = language);
    Provider.of<LanguageProvider>(context, listen: false).changeLanguage(language);
    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Language updated to ${_getLanguageName(language)}'),
        backgroundColor: Color(0xFF234823),
      ),
    );
  }

  Future<void> _updateSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settings updated'),
        backgroundColor: Color(0xFF234823),
      ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'en': return 'English';
      case 'hi': return 'हिंदी';
      case 'mr': return 'मराठी';
      default: return 'English';
    }
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFFE0FFC2),
        title: Text(
          'Select Language',
          style: TextStyle(color: Color(0xFF234823)),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...LanguageProvider.supportedLanguages.map((language) {
                return ListTile(
                  title: Text(language['name']!),
                  leading: Radio<String>(
                    value: language['code']!,
                    groupValue: _selectedLanguage,
                    onChanged: (value) {
                      Navigator.pop(context);
                      if (value != null) _updateLanguage(value);
                    },
                    activeColor: Color(0xFF234823),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFFE0FFC2),
        title: Text(
          'Select Theme',
          style: TextStyle(color: Color(0xFF234823)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Light Theme', style: TextStyle(color: Color(0xFF234823))),
              leading: Radio<String>(
                value: 'light',
                groupValue: _selectedTheme,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() => _selectedTheme = value!);
                  _updateSetting('theme', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),
            ListTile(
              title: Text('Dark Theme', style: TextStyle(color: Color(0xFF234823))),
              leading: Radio<String>(
                value: 'dark',
                groupValue: _selectedTheme,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() => _selectedTheme = value!);
                  _updateSetting('theme', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),
            ListTile(
              title: Text('System Default', style: TextStyle(color: Color(0xFF234823))),
              leading: Radio<String>(
                value: 'system',
                groupValue: _selectedTheme,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() => _selectedTheme = value!);
                  _updateSetting('theme', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.settings),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Settings Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Row(
                children: [
                  Icon(Icons.settings, size: 30, color: Color(0xFF234823)),
                  SizedBox(width: 12),
                  Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF234823),
                    ),
                  ),
                ],
              ),
            ),

            // Account Section
            _buildSectionHeader('Account'),
            _buildSettingCard(
              icon: Icons.person,
              title: 'Username',
              subtitle: widget.username,
              onTap: null,
            ),

            // App Settings Section
            _buildSectionHeader('App Settings'),
            _buildSettingCard(
              icon: Icons.language,
              title: 'Language',
              subtitle: _getLanguageName(_selectedLanguage),
              onTap: _showLanguageDialog,
            ),
            _buildSettingCard(
              icon: Icons.color_lens,
              title: 'Theme',
              subtitle: '${_selectedTheme[0].toUpperCase()}${_selectedTheme.substring(1)}',
              onTap: _showThemeDialog,
            ),
            _buildSettingCard(
              icon: Icons.notifications,
              title: 'Notifications',
              trailing: Switch(
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() => _notificationsEnabled = value);
                  _updateSetting('notifications_enabled', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),

            // Scan Settings Section
            _buildSectionHeader('Scan Settings'),
            _buildSettingCard(
              icon: Icons.camera,
              title: 'Auto Scan',
              subtitle: 'Automatically scan when image is selected',
              trailing: Switch(
                value: _autoScanEnabled,
                onChanged: (value) {
                  setState(() => _autoScanEnabled = value);
                  _updateSetting('auto_scan', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),
            _buildSettingCard(
              icon: Icons.history,
              title: 'Save Scan History',
              subtitle: 'Keep record of previous scans',
              trailing: Switch(
                value: _saveHistory,
                onChanged: (value) {
                  setState(() => _saveHistory = value);
                  _updateSetting('save_history', value);
                },
                activeColor: Color(0xFF234823),
              ),
            ),

            // Help & Support Section
            _buildSectionHeader('Help & Support'),
            _buildSettingCard(
              icon: Icons.help_outline,
              title: 'Help Center',
              onTap: () {
                // Add help center navigation
              },
            ),
            _buildSettingCard(
              icon: Icons.info_outline,
              title: 'About',
              onTap: () {
                // Add about page navigation
              },
            ),

            // Version Info
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                'Version 1.0.0',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF234823),
                  fontSize: 14,
                ),
              ),
            ),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 32.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF234823),
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF234823),
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF234823)),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Color(0xFF234823),
          ),
        ),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
} 