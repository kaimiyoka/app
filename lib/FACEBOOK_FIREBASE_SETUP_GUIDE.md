# Facebook Developers + Firebase Integration Guide

## Overview
Your Flutter app already has Facebook authentication integrated! Here's how to complete the setup and use it effectively.

## 🔧 Setup Steps

### 1. Facebook Developers Console Setup

1. **Create Facebook App:**
   - Go to [developers.facebook.com](https://developers.facebook.com)
   - Click "Create App" → Choose "Consumer" or "Business"
   - Enter app name and contact email

2. **Get Credentials:**
   - **App ID**: Found in App Dashboard → Settings → Basic
   - **App Secret**: Found in App Dashboard → Settings → Basic
   - **Client Token**: Found in App Dashboard → Settings → Advanced

3. **Configure Facebook Login:**
   - Go to Products → Add Product → Facebook Login
   - In Facebook Login Settings:
     - Valid OAuth Redirect URIs: `https://YOUR_PROJECT_ID.firebaseapp.com/__/auth/handler`
     - Valid Domains: Your app domain

4. **Android Settings (if targeting Android):**
   - Go to Settings → Basic → Add Platform → Android
   - Add your package name: `com.example.flutter_application_1`
   - Add Class Name: `com.example.flutter_application_1.MainActivity`
   - Add your Key Hash (see instructions below)

### 2. Firebase Console Setup

1. **Enable Facebook Auth:**
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Authentication → Sign-in method → Facebook → Enable
   - Enter your Facebook App ID and App Secret
   - Copy the OAuth redirect URI and add it to Facebook app settings

### 3. Replace Placeholder Values

You need to replace the placeholder values in your configuration files:

#### Android (`android/app/src/main/res/values/strings.xml`):
```xml
<string name="facebook_app_id">YOUR_ACTUAL_FACEBOOK_APP_ID</string>
<string name="fb_login_protocol_scheme">fbYOUR_ACTUAL_FACEBOOK_APP_ID</string>
<string name="facebook_client_token">YOUR_ACTUAL_FACEBOOK_CLIENT_TOKEN</string>
```

#### iOS (`ios/Runner/Info.plist`):
```xml
<string>fbYOUR_ACTUAL_FACEBOOK_APP_ID</string>
<string>YOUR_ACTUAL_FACEBOOK_APP_ID</string>
<string>YOUR_ACTUAL_FACEBOOK_CLIENT_TOKEN</string>
```

### 4. Generate Android Key Hash (for Android)

Run this command in your terminal:
```bash
keytool -exportcert -alias androiddebugkey -keystore ~/.android/debug.keystore | openssl sha1 -binary | openssl base64
```
Default password is usually `android`

## 🚀 Usage Examples

### Basic Facebook Login
```dart
// In your widget
ElevatedButton(
  onPressed: () async {
    try {
      final userCredential = await AuthService().signInWithFacebook();
      if (userCredential != null) {
        // Login successful
        print('Welcome ${userCredential.user?.displayName}');
      }
    } catch (e) {
      // Handle error
      print('Login failed: $e');
    }
  },
  child: Text('Login with Facebook'),
)
```

### Check Login Status
```dart
// Listen to auth state changes
StreamBuilder<User?>(
  stream: AuthService().authStateChanges,
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      return HomePage(); // User is logged in
    } else {
      return LoginPage(); // User is not logged in
    }
  },
)
```

### Get User Information
```dart
final authService = AuthService();
if (authService.isSignedIn) {
  String name = authService.userDisplayName;
  String email = authService.userEmail;
  String photoUrl = authService.userPhotoUrl;
}
```

## 🔍 Testing

1. **Test Facebook Login:**
   - Make sure you've replaced all placeholder values
   - Test on a physical device (Facebook login doesn't work well on emulators)
   - Check Firebase Authentication console to see if users appear

2. **Debug Common Issues:**
   - Invalid key hash: Regenerate and update in Facebook console
   - App not live: Set app to "Live" mode in Facebook console for production
   - Permissions: Ensure your Facebook app has proper permissions

## 📱 Platform-Specific Notes

### Android
- Key hash must be added to Facebook app settings
- Package name must match exactly
- Test on physical device for best results

### iOS
- Bundle ID must be added to Facebook app settings
- URL schemes must be configured correctly
- Test on physical device for best results

## 🔐 Security Best Practices

1. **Never commit sensitive keys to version control**
2. **Use environment variables for production**
3. **Enable app secret proof in production**
4. **Regularly rotate your app secret**
5. **Use proper permissions (only request what you need)**

## 📞 Support

If you encounter issues:
1. Check Firebase Authentication logs
2. Check Facebook App Events in Facebook console
3. Verify all configuration values are correct
4. Test on physical devices, not emulators