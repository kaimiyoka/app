import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../nav_bar_feature/profile_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                _accountCard(context, settings),
                _notificationsCard(context, settings),
                _appearanceCard(context, settings),
                _privacySecurityCard(context, settings),
                _supportLegalCard(context, settings),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _appearanceCard(BuildContext context, SettingsProvider settings) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: const Text(
          "Appearance / Display",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "Light/Dark mode toggle, font size, language selection, theme.",
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Dark Mode Toggle
                ListTile(
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Toggle between light and dark theme'),
                  trailing: Switch(
                    value: settings.isDarkMode,
                    onChanged: (value) {
                      settings.toggleDarkMode();
                    },
                  ),
                ),
                const Divider(),

                // Font Size Slider
                ListTile(
                  title: const Text('Font Size'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Adjust text size throughout the app'),
                      const SizedBox(height: 8),
                      Slider(
                        value: settings.fontSize,
                        min: 12.0,
                        max: 24.0,
                        divisions: 6,
                        label: settings.fontSize.round().toString(),
                        onChanged: (value) {
                          settings.setFontSize(value);
                        },
                      ),
                      Text(
                        'Current size: ${settings.fontSize.round()}px',
                        style: TextStyle(fontSize: settings.fontSize),
                      ),
                    ],
                  ),
                ),
                const Divider(),

                // Language Selection
                ListTile(
                  title: const Text('Language'),
                  subtitle: const Text('Select your preferred language'),
                  trailing: SizedBox(
                    width: 120,
                    child: DropdownButton<String>(
                      value: settings.selectedLanguage,
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(
                          value: 'English',
                          child: Text('English'),
                        ),
                        DropdownMenuItem(
                          value: 'Spanish',
                          child: Text('Español'),
                        ),
                        DropdownMenuItem(
                          value: 'French',
                          child: Text('Français'),
                        ),
                        DropdownMenuItem(
                          value: 'German',
                          child: Text('Deutsch'),
                        ),
                        DropdownMenuItem(value: 'Japanese', child: Text('日本語')),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          settings.setLanguage(value);
                        }
                      },
                    ),
                  ),
                ),
                const Divider(),

                // Theme Selection
                ListTile(
                  title: const Text('Theme'),
                  subtitle: const Text('Choose your app theme'),
                  trailing: SizedBox(
                    width: 100,
                    child: DropdownButton<String>(
                      value: settings.selectedTheme,
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(
                          value: 'Default',
                          child: Text('Default'),
                        ),
                        DropdownMenuItem(value: 'Blue', child: Text('Blue')),
                        DropdownMenuItem(value: 'Green', child: Text('Green')),
                        DropdownMenuItem(
                          value: 'Purple',
                          child: Text('Purple'),
                        ),
                        DropdownMenuItem(
                          value: 'Orange',
                          child: Text('Orange'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          settings.setTheme(value);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _accountCard(BuildContext context, SettingsProvider settings) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: const Text(
          "Account Setting",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "Profile info, change password, linked accounts, delete account.",
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Profile Info
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Profile'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.profileName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        settings.profileEmail,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },
                ),
                const Divider(),

                // Change Password
                ListTile(
                  leading: const Icon(Icons.lock),
                  title: const Text('Change Password'),
                  subtitle: const Text('Update your account password'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to change password page
                  },
                ),
                const Divider(),

                // Sign Out
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.orange),
                  title: const Text('Sign Out'),
                  subtitle: const Text('Log out of your account'),
                  onTap: () {
                    // Show sign out dialog
                  },
                ),
                const Divider(),

                // Delete Account
                ListTile(
                  leading: const Icon(Icons.delete_forever, color: Colors.red),
                  title: const Text(
                    'Delete Account',
                    style: TextStyle(color: Colors.red),
                  ),
                  subtitle: const Text('Permanently delete your account'),
                  onTap: () {
                    // Show delete account dialog
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _notificationsCard(BuildContext context, SettingsProvider settings) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: const Text(
          "Notifications",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "Enable/disable push notifications, set notification preferences.",
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Push Notifications
                ListTile(
                  title: const Text('Push Notifications'),
                  subtitle: const Text('Receive notifications on your device'),
                  trailing: Switch(
                    value: settings.pushNotifications,
                    onChanged: (value) {
                      settings.togglePushNotifications();
                    },
                  ),
                ),
                const Divider(),

                // Email Notifications
                ListTile(
                  title: const Text('Email Notifications'),
                  subtitle: const Text('Receive updates via email'),
                  trailing: Switch(
                    value: settings.emailNotifications,
                    onChanged: (value) {
                      settings.toggleEmailNotifications();
                    },
                  ),
                ),
                const Divider(),

                // Weather Alerts
                ListTile(
                  title: const Text('Weather Alerts'),
                  subtitle: const Text('Get notified about severe weather'),
                  trailing: Switch(
                    value: settings.weatherAlerts,
                    onChanged: (value) {
                      settings.toggleWeatherAlerts();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _privacySecurityCard(BuildContext context, SettingsProvider settings) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: const Text(
          "Privacy & Security",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "App permission, enable/disable biometric login, session management, two factor authentication.",
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Location Access
                ListTile(
                  title: const Text('Location Access'),
                  subtitle: const Text('Allow app to access your location'),
                  trailing: Switch(
                    value: settings.locationAccess,
                    onChanged: (value) {
                      settings.toggleLocationAccess();
                    },
                  ),
                ),
                const Divider(),

                // Data Collection
                ListTile(
                  title: const Text('Data Collection'),
                  subtitle: const Text('Allow collection of usage data'),
                  trailing: Switch(
                    value: settings.dataCollection,
                    onChanged: (value) {
                      settings.toggleDataCollection();
                    },
                  ),
                ),
                const Divider(),

                // Two-Factor Authentication
                ListTile(
                  title: const Text('Two-Factor Authentication'),
                  subtitle: const Text('Add extra security to your account'),
                  trailing: Switch(
                    value: settings.twoFactorAuth,
                    onChanged: (value) {
                      settings.toggleTwoFactorAuth();
                    },
                  ),
                ),
                const Divider(),

                // Biometric Login
                ListTile(
                  leading: const Icon(Icons.fingerprint),
                  title: const Text('Biometric Login'),
                  subtitle: const Text('Use fingerprint or face ID'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to biometric settings
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _supportLegalCard(BuildContext context, SettingsProvider settings) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ExpansionTile(
        title: const Text(
          "Support & Legal",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "Contact us, Report a bug, FAQs / Help Center, Rate the app, terms of service, privacy policy, licenses.",
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Help Center
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Help Center'),
                  subtitle: const Text('FAQs and troubleshooting'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to help center
                  },
                ),
                const Divider(),

                // Contact Us
                ListTile(
                  leading: const Icon(Icons.contact_support),
                  title: const Text('Contact Us'),
                  subtitle: const Text('Get in touch with support'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to contact page
                  },
                ),
                const Divider(),

                // Report a Bug
                ListTile(
                  leading: const Icon(Icons.bug_report),
                  title: const Text('Report a Bug'),
                  subtitle: const Text('Help us improve the app'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to bug report page
                  },
                ),
                const Divider(),

                // Rate the App
                ListTile(
                  leading: const Icon(Icons.star_rate),
                  title: const Text('Rate the App'),
                  subtitle: const Text('Share your feedback'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Open app store rating
                  },
                ),
                const Divider(),

                // Terms of Service
                ListTile(
                  leading: const Icon(Icons.article),
                  title: const Text('Terms of Service'),
                  subtitle: const Text('Read our terms and conditions'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to terms page
                  },
                ),
                const Divider(),

                // Privacy Policy
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('Privacy Policy'),
                  subtitle: const Text('How we handle your data'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to privacy policy page
                  },
                ),
                const Divider(),

                // Licenses
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('Licenses'),
                  subtitle: const Text('Open source libraries used'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // Navigate to licenses page
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
