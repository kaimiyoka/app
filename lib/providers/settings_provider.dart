import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/notification_service.dart';

class SettingsProvider extends ChangeNotifier {
  // Appearance settings
  bool _isDarkMode = false;
  String _selectedLanguage = 'English';
  double _fontSize = 16.0;
  String _selectedTheme = 'Default';

  // Account settings
  String _profileName = 'John Doe';
  String _profileEmail = 'john.doe@example.com';
  String _profilePhone = '+1 234 567 8900';
  String _profileBio = 'Add your bio here...';
  String _profileImagePath = '';

  // Notification settings
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _weatherAlerts = true;

  // Privacy & Security settings
  bool _locationAccess = true;
  bool _dataCollection = false;
  bool _twoFactorAuth = false;

  // Educational Progress & Knowledge Quests
  int _articlesRead = 0;
  int _quizzesCompleted = 0;
  int _challengesCompleted = 0;
  int _appUsageMinutes = 0;
  int _journalEntriesCount = 0;
  bool _knowledgeQuestsUnlocked = false;
  bool _puzzleUnlockCompleted = false;
  bool _secretStudyRoomUnlocked = false;
  bool _secretClassroomUnlocked = false;
  bool _combinationUnlockCompleted = false;
  bool _introductionCompleted = false;
  List<String> _completedPuzzles = [];
  List<String> _discoveredFacts = [];
  DateTime? _firstAppUsage;
  DateTime? _lastActivity;

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get selectedLanguage => _selectedLanguage;
  double get fontSize => _fontSize;
  String get selectedTheme => _selectedTheme;
  String get profileName => _profileName;
  String get profileEmail => _profileEmail;
  String get profilePhone => _profilePhone;
  String get profileBio => _profileBio;
  String get profileImagePath => _profileImagePath;
  bool get pushNotifications => _pushNotifications;
  bool get emailNotifications => _emailNotifications;
  bool get weatherAlerts => _weatherAlerts;
  bool get locationAccess => _locationAccess;
  bool get dataCollection => _dataCollection;
  bool get twoFactorAuth => _twoFactorAuth;

  // Educational Progress & Knowledge Quests getters
  int get articlesRead => _articlesRead;
  int get quizzesCompleted => _quizzesCompleted;
  int get challengesCompleted => _challengesCompleted;
  int get appUsageMinutes => _appUsageMinutes;
  int get journalEntriesCount => _journalEntriesCount;
  bool get knowledgeQuestsUnlocked => _knowledgeQuestsUnlocked;
  bool get puzzleUnlockCompleted => _puzzleUnlockCompleted;
  bool get secretStudyRoomUnlocked => _secretStudyRoomUnlocked;
  bool get secretClassroomUnlocked => _secretClassroomUnlocked;
  bool get combinationUnlockCompleted => _combinationUnlockCompleted;
  bool get introductionCompleted => _introductionCompleted;
  List<String> get completedPuzzles => List.from(_completedPuzzles);
  List<String> get discoveredFacts => List.from(_discoveredFacts);
  DateTime? get firstAppUsage => _firstAppUsage;
  DateTime? get lastActivity => _lastActivity;

  // Theme data based on settings
  ThemeData get themeData {
    ColorScheme colorScheme;

    if (_isDarkMode) {
      colorScheme = _getColorScheme(true);
    } else {
      colorScheme = _getColorScheme(false);
    }

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      brightness: _isDarkMode ? Brightness.dark : Brightness.light,
      textTheme: TextTheme(
        bodyLarge: TextStyle(fontSize: _fontSize),
        bodyMedium: TextStyle(fontSize: _fontSize - 2),
        bodySmall: TextStyle(fontSize: _fontSize - 4),
        titleLarge: TextStyle(
          fontSize: _fontSize + 8,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: TextStyle(
          fontSize: _fontSize + 4,
          fontWeight: FontWeight.bold,
        ),
        titleSmall: TextStyle(
          fontSize: _fontSize + 2,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: TextStyle(
          fontSize: _fontSize + 16,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          fontSize: _fontSize + 12,
          fontWeight: FontWeight.bold,
        ),
        headlineSmall: TextStyle(
          fontSize: _fontSize + 8,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  ColorScheme _getColorScheme(bool isDark) {
    switch (_selectedTheme) {
      case 'Blue':
        return isDark
            ? ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              )
            : ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              );
      case 'Green':
        return isDark
            ? ColorScheme.fromSeed(
                seedColor: Colors.green,
                brightness: Brightness.dark,
              )
            : ColorScheme.fromSeed(
                seedColor: Colors.green,
                brightness: Brightness.light,
              );
      case 'Purple':
        return isDark
            ? ColorScheme.fromSeed(
                seedColor: Colors.purple,
                brightness: Brightness.dark,
              )
            : ColorScheme.fromSeed(
                seedColor: Colors.purple,
                brightness: Brightness.light,
              );
      case 'Orange':
        return isDark
            ? ColorScheme.fromSeed(
                seedColor: Colors.orange,
                brightness: Brightness.dark,
              )
            : ColorScheme.fromSeed(
                seedColor: Colors.orange,
                brightness: Brightness.light,
              );
      default:
        return isDark
            ? ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.dark,
              )
            : ColorScheme.fromSeed(
                seedColor: Colors.deepPurple,
                brightness: Brightness.light,
              );
    }
  }

  // Setters with persistence
  void toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await _saveSettings();
  }

  void setLanguage(String language) async {
    _selectedLanguage = language;
    notifyListeners();
    await _saveSettings();
  }

  void setFontSize(double size) async {
    _fontSize = size;
    notifyListeners();
    await _saveSettings();
  }

  void setTheme(String theme) async {
    _selectedTheme = theme;
    notifyListeners();
    await _saveSettings();
  }

  void setProfileName(String name) async {
    _profileName = name;
    notifyListeners();
    await _saveSettings();
  }

  void setProfileEmail(String email) async {
    _profileEmail = email;
    notifyListeners();
    await _saveSettings();
  }

  void setProfilePhone(String phone) async {
    _profilePhone = phone;
    notifyListeners();
    await _saveSettings();
  }

  void setProfileBio(String bio) async {
    _profileBio = bio;
    notifyListeners();
    await _saveSettings();
  }

  void setProfileImagePath(String path) async {
    _profileImagePath = path;
    notifyListeners();
    await _saveSettings();
  }

  void togglePushNotifications() async {
    _pushNotifications = !_pushNotifications;
    notifyListeners();
    await _saveSettings();

    // Handle notification scheduling based on setting
    if (_pushNotifications) {
      await NotificationService().scheduleDailyDiaryReminder();
      await NotificationService().scheduleMentalHealthCheckIn();
    } else {
      await NotificationService().cancelAllNotifications();
    }
  }

  void toggleEmailNotifications() async {
    _emailNotifications = !_emailNotifications;
    notifyListeners();
    await _saveSettings();
  }

  void toggleWeatherAlerts() async {
    _weatherAlerts = !_weatherAlerts;
    notifyListeners();
    await _saveSettings();
  }

  void toggleLocationAccess() async {
    _locationAccess = !_locationAccess;
    notifyListeners();
    await _saveSettings();
  }

  void toggleDataCollection() async {
    _dataCollection = !_dataCollection;
    notifyListeners();
    await _saveSettings();
  }

  void toggleTwoFactorAuth() async {
    _twoFactorAuth = !_twoFactorAuth;
    notifyListeners();
    await _saveSettings();
  }

  // Educational Progress & Knowledge Quests setters
  void incrementArticlesRead() async {
    _articlesRead++;
    _checkKnowledgeQuestsUnlock();
    notifyListeners();
    await _saveSettings();
  }

  void incrementQuizzesCompleted() async {
    _quizzesCompleted++;
    _checkKnowledgeQuestsUnlock();
    notifyListeners();
    await _saveSettings();
  }

  void incrementChallengesCompleted() async {
    _challengesCompleted++;
    _checkKnowledgeQuestsUnlock();
    notifyListeners();
    await _saveSettings();
  }

  void addAppUsageMinutes(int minutes) async {
    _appUsageMinutes += minutes;
    _checkTimeBasedUnlocks();
    notifyListeners();
    await _saveSettings();
  }

  void incrementJournalEntries() async {
    _journalEntriesCount++;
    _checkCombinationUnlocks();
    notifyListeners();
    await _saveSettings();
  }

  void completePuzzle(String puzzleId) async {
    if (!_completedPuzzles.contains(puzzleId)) {
      _completedPuzzles.add(puzzleId);
      _puzzleUnlockCompleted =
          _completedPuzzles.length >= 3; // Unlock after 3 puzzles
      notifyListeners();
      await _saveSettings();
    }
  }

  void addDiscoveredFact(String fact) async {
    if (!_discoveredFacts.contains(fact)) {
      _discoveredFacts.add(fact);
      notifyListeners();
      await _saveSettings();
    }
  }

  void unlockSecretClassroom() async {
    _secretClassroomUnlocked = true;
    notifyListeners();
    await _saveSettings();
  }

  void markCombinationUnlockCompleted() async {
    _combinationUnlockCompleted = true;
    notifyListeners();
    await _saveSettings();
  }

  void setIntroductionCompleted(bool completed) async {
    _introductionCompleted = completed;
    notifyListeners();
    await _saveSettings();
  }

  // Universal unlock command - unlocks all Knowledge Quest features
  void unlockAllFeatures() async {
    _knowledgeQuestsUnlocked = true;
    _puzzleUnlockCompleted = true;
    _secretStudyRoomUnlocked = true;
    _secretClassroomUnlocked = true;
    _combinationUnlockCompleted = true;

    // Also set some minimum progress to make features meaningful
    if (_articlesRead < 5) _articlesRead = 5;
    if (_quizzesCompleted < 3) _quizzesCompleted = 3;
    if (_appUsageMinutes < 60) _appUsageMinutes = 60;
    if (_journalEntriesCount < 3) _journalEntriesCount = 3;
    if (_completedPuzzles.length < 3) {
      _completedPuzzles = ['puzzle_1', 'puzzle_2', 'puzzle_3'];
    }

    notifyListeners();
    await _saveSettings();
  }

  // Lock all features command - makes all Knowledge Quest features invisible/locked
  void lockAllFeatures() async {
    _knowledgeQuestsUnlocked = false;
    _puzzleUnlockCompleted = false;
    _secretStudyRoomUnlocked = false;
    _secretClassroomUnlocked = false;
    _combinationUnlockCompleted = false;
    _introductionCompleted = false;

    // Reset progress to locked state
    _articlesRead = 0;
    _quizzesCompleted = 0;
    _appUsageMinutes = 0;
    _journalEntriesCount = 0;
    _completedPuzzles = [];

    notifyListeners();
    await _saveSettings();
  }

  void initializeAppUsage() async {
    _firstAppUsage ??= DateTime.now();
    _lastActivity = DateTime.now();
    notifyListeners();
    await _saveSettings();
  }

  // Check unlock conditions
  void _checkKnowledgeQuestsUnlock() {
    if (_articlesRead >= 5 ||
        _quizzesCompleted >= 3 ||
        _challengesCompleted >= 2) {
      _knowledgeQuestsUnlocked = true;
    }
  }

  void _checkTimeBasedUnlocks() {
    if (_appUsageMinutes >= 60) {
      // 60 minutes of usage
      _secretStudyRoomUnlocked = true;
    }
  }

  void _checkCombinationUnlocks() {
    if (_journalEntriesCount >= 3 && _appUsageMinutes >= 30) {
      _combinationUnlockCompleted = true;
    }
  }

  // Persistence methods
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _selectedLanguage = prefs.getString('selectedLanguage') ?? 'English';
    _fontSize = prefs.getDouble('fontSize') ?? 16.0;
    _selectedTheme = prefs.getString('selectedTheme') ?? 'Default';
    _profileName = prefs.getString('profileName') ?? 'John Doe';
    _profileEmail = prefs.getString('profileEmail') ?? 'john.doe@example.com';
    _profilePhone = prefs.getString('profilePhone') ?? '+1 234 567 8900';
    _profileBio = prefs.getString('profileBio') ?? 'Add your bio here...';
    _profileImagePath = prefs.getString('profileImagePath') ?? '';
    _pushNotifications = prefs.getBool('pushNotifications') ?? true;
    _emailNotifications = prefs.getBool('emailNotifications') ?? false;
    _weatherAlerts = prefs.getBool('weatherAlerts') ?? true;
    _locationAccess = prefs.getBool('locationAccess') ?? true;
    _dataCollection = prefs.getBool('dataCollection') ?? false;
    _twoFactorAuth = prefs.getBool('twoFactorAuth') ?? false;

    // Load educational progress
    _articlesRead = prefs.getInt('articlesRead') ?? 0;
    _quizzesCompleted = prefs.getInt('quizzesCompleted') ?? 0;
    _challengesCompleted = prefs.getInt('challengesCompleted') ?? 0;
    _appUsageMinutes = prefs.getInt('appUsageMinutes') ?? 0;
    _journalEntriesCount = prefs.getInt('journalEntriesCount') ?? 0;
    _knowledgeQuestsUnlocked =
        prefs.getBool('knowledgeQuestsUnlocked') ?? false;
    _puzzleUnlockCompleted = prefs.getBool('puzzleUnlockCompleted') ?? false;
    _secretStudyRoomUnlocked =
        prefs.getBool('secretStudyRoomUnlocked') ?? false;
    _secretClassroomUnlocked =
        prefs.getBool('secretClassroomUnlocked') ?? false;
    _combinationUnlockCompleted =
        prefs.getBool('combinationUnlockCompleted') ?? false;
    _introductionCompleted = prefs.getBool('introductionCompleted') ?? false;
    _completedPuzzles = prefs.getStringList('completedPuzzles') ?? [];
    _discoveredFacts = prefs.getStringList('discoveredFacts') ?? [];

    // Load date fields
    final firstUsageString = prefs.getString('firstAppUsage');
    _firstAppUsage = firstUsageString != null
        ? DateTime.parse(firstUsageString)
        : null;
    final lastActivityString = prefs.getString('lastActivity');
    _lastActivity = lastActivityString != null
        ? DateTime.parse(lastActivityString)
        : null;

    notifyListeners();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setString('selectedLanguage', _selectedLanguage);
    await prefs.setDouble('fontSize', _fontSize);
    await prefs.setString('selectedTheme', _selectedTheme);
    await prefs.setString('profileName', _profileName);
    await prefs.setString('profileEmail', _profileEmail);
    await prefs.setString('profilePhone', _profilePhone);
    await prefs.setString('profileBio', _profileBio);
    await prefs.setString('profileImagePath', _profileImagePath);
    await prefs.setBool('pushNotifications', _pushNotifications);
    await prefs.setBool('emailNotifications', _emailNotifications);
    await prefs.setBool('weatherAlerts', _weatherAlerts);
    await prefs.setBool('locationAccess', _locationAccess);
    await prefs.setBool('dataCollection', _dataCollection);
    await prefs.setBool('twoFactorAuth', _twoFactorAuth);

    // Save educational progress
    await prefs.setInt('articlesRead', _articlesRead);
    await prefs.setInt('quizzesCompleted', _quizzesCompleted);
    await prefs.setInt('challengesCompleted', _challengesCompleted);
    await prefs.setInt('appUsageMinutes', _appUsageMinutes);
    await prefs.setInt('journalEntriesCount', _journalEntriesCount);
    await prefs.setBool('knowledgeQuestsUnlocked', _knowledgeQuestsUnlocked);
    await prefs.setBool('puzzleUnlockCompleted', _puzzleUnlockCompleted);
    await prefs.setBool('secretStudyRoomUnlocked', _secretStudyRoomUnlocked);
    await prefs.setBool('secretClassroomUnlocked', _secretClassroomUnlocked);
    await prefs.setBool(
      'combinationUnlockCompleted',
      _combinationUnlockCompleted,
    );
    await prefs.setBool('introductionCompleted', _introductionCompleted);
    await prefs.setStringList('completedPuzzles', _completedPuzzles);
    await prefs.setStringList('discoveredFacts', _discoveredFacts);

    // Save date fields
    if (_firstAppUsage != null) {
      await prefs.setString('firstAppUsage', _firstAppUsage!.toIso8601String());
    }
    if (_lastActivity != null) {
      await prefs.setString('lastActivity', _lastActivity!.toIso8601String());
    }
  }

  // Method to reset all settings
  Future<void> resetSettings() async {
    _isDarkMode = false;
    _selectedLanguage = 'English';
    _fontSize = 16.0;
    _selectedTheme = 'Default';
    _profileName = 'John Doe';
    _profileEmail = 'john.doe@example.com';
    _profilePhone = '+1 234 567 8900';
    _profileBio = 'Add your bio here...';
    _profileImagePath = '';
    _pushNotifications = true;
    _emailNotifications = false;
    _weatherAlerts = true;
    _locationAccess = true;
    _dataCollection = false;
    _twoFactorAuth = false;

    notifyListeners();
    await _saveSettings();
  }
}
