import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/pages/login_or_register_page.dart';
import 'package:flutter_application_1/pages/introduction_page.dart';
import 'package:flutter_application_1/providers/settings_provider.dart';
import 'package:flutter_application_1/services/auth_service.dart';
import 'home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // user is logged in
          if (snapshot.hasData) {
            return Consumer<SettingsProvider>(
              builder: (context, settings, child) {
                final authService = AuthService();
                final isNewUser = authService.isNewUser;
                
                // If it's a new user and they haven't completed introduction
                if (isNewUser && !settings.introductionCompleted) {
                  return const IntroductionPage();
                }
                
                // Otherwise go to home page
                return HomePage();
              },
            );
          } else {
            return LoginOrRegisterPage(); // Navigate to login page
          }
        },
      ),
    );
  }
}
