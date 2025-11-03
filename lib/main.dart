import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'pages/auth_page.dart';
import 'providers/settings_provider.dart';
import 'services/notification_service.dart';
import 'firebase_options.dart';
import 'services/inactivity_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Initialize notifications
  await NotificationService().initialize();
  // Check inactivity and auto-logout
  await InactivityService.checkAndLogoutIfInactive();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsProvider()..loadSettings(),
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: settings.themeData,
            home: const AuthPage(),
          );
        },
      ),
    );
  }
}
