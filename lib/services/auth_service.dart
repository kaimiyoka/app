import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  User? get currentUser => _firebaseAuth.currentUser;

  // Stream of auth changes
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Sign in with email and password
  Future<UserCredential?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User canceled the sign-in
        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      // This will automatically create an account if it doesn't exist
      final UserCredential userCredential = 
          await _firebaseAuth.signInWithCredential(credential);

      // Check if this is a new user
      if (userCredential.additionalUserInfo?.isNewUser == true) {
        if (kDebugMode) {
          print('New Google account created for: ${googleUser.email}');
        }
        
        // Update user profile with Google information
        await userCredential.user?.updateDisplayName(googleUser.displayName);
        await userCredential.user?.updatePhotoURL(googleUser.photoUrl);
      } else {
        if (kDebugMode) {
          print('Existing Google user signed in: ${googleUser.email}');
        }
      }

      return userCredential;
    } catch (e) {
      if (kDebugMode) {
        print('Google Sign-In Error: $e');
      }
      throw 'Failed to sign in with Google: ${e.toString()}';
    }
  }

  // Sign in with Facebook
  Future<UserCredential?> signInWithFacebook() async {
    try {
      // Trigger the sign-in flow
      final LoginResult loginResult = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (loginResult.status == LoginStatus.success) {
        // Create a credential from the access token
        final OAuthCredential facebookAuthCredential =
            FacebookAuthProvider.credential(
              loginResult.accessToken!.tokenString,
            );

        // Sign in to Firebase with the Facebook credential
        // This will automatically create an account if it doesn't exist
        final UserCredential userCredential = 
            await _firebaseAuth.signInWithCredential(facebookAuthCredential);

        // Check if this is a new user
        if (userCredential.additionalUserInfo?.isNewUser == true) {
          if (kDebugMode) {
            print('New Facebook account created for: ${userCredential.user?.email}');
          }
          
          // Get additional Facebook user data
          final userData = await FacebookAuth.instance.getUserData();
          
          // Update user profile with Facebook information
          await userCredential.user?.updateDisplayName(userData['name']);
          if (userData['picture'] != null && userData['picture']['data'] != null) {
            await userCredential.user?.updatePhotoURL(userData['picture']['data']['url']);
          }
        } else {
          if (kDebugMode) {
            print('Existing Facebook user signed in: ${userCredential.user?.email}');
          }
        }

        return userCredential;
      } else if (loginResult.status == LoginStatus.cancelled) {
        // User cancelled the login
        return null;
      } else {
        throw 'Facebook login failed: ${loginResult.message}';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Facebook Sign-In Error: $e');
      }
      throw 'Failed to sign in with Facebook: ${e.toString()}';
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      // Sign out from Google
      await _googleSignIn.signOut();

      // Sign out from Facebook
      await FacebookAuth.instance.logOut();

      // Sign out from Firebase
      await _firebaseAuth.signOut();
    } catch (e) {
      if (kDebugMode) {
        print('Sign out error: $e');
      }
      throw 'Failed to sign out: ${e.toString()}';
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Handle Firebase Auth exceptions
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'The account already exists for that email.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with a different sign-in method. Try signing in with that method first.';
      case 'invalid-credential':
        return 'The credential is invalid or expired.';
      case 'credential-already-in-use':
        return 'This account is already linked with another user.';
      case 'provider-already-linked':
        return 'This account is already linked with this provider.';
      case 'no-such-provider':
        return 'User was not linked to this provider.';
      case 'requires-recent-login':
        return 'This operation requires recent authentication. Please sign in again.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      default:
        return 'An error occurred: ${e.message}';
    }
  }

  // Check if user is signed in
  bool get isSignedIn => currentUser != null;

  // Get user display name
  String get userDisplayName => currentUser?.displayName ?? 'User';

  // Get user email
  String get userEmail => currentUser?.email ?? '';

  // Get user photo URL
  String get userPhotoUrl => currentUser?.photoURL ?? '';

  // Check if current user is new (created recently)
  bool get isNewUser {
    final user = currentUser;
    if (user == null) return false;
    
    final creationTime = user.metadata.creationTime;
    final lastSignInTime = user.metadata.lastSignInTime;
    
    if (creationTime == null || lastSignInTime == null) return false;
    
    // Consider user "new" if account was created within the last minute
    final timeDifference = lastSignInTime.difference(creationTime).inMinutes;
    return timeDifference < 1;
  }

  // Get user creation date
  DateTime? get userCreationDate => currentUser?.metadata.creationTime;

  // Get last sign in date
  DateTime? get lastSignInDate => currentUser?.metadata.lastSignInTime;
}
