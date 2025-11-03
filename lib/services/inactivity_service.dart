import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';

class InactivityService {
  static const String lastActiveKey = 'last_active_timestamp';
  static const Duration maxInactivity = Duration(hours: 6); // Change as needed

  // Call this on app resume or launch
  static Future<void> checkAndLogoutIfInactive() async {
    final prefs = await SharedPreferences.getInstance();
    final lastActive = prefs.getInt(lastActiveKey);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (lastActive != null) {
      final diff = now - lastActive;
      if (diff > maxInactivity.inMilliseconds) {
        await FirebaseAuth.instance.signOut();
      }
    }
    // Always update last active timestamp
    await prefs.setInt(lastActiveKey, now);
  }
}
