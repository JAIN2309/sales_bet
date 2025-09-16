import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';
import 'firebase_service.dart';

class AuthService {
  static AuthService? _instance;
  static AuthService get instance => _instance ??= AuthService._();
  AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
 final GoogleSignIn _googleSignIn = GoogleSignIn(
  scopes: ['email', 'profile'],
);
  final FirebaseService _firebaseService = FirebaseService.instance;

  // Current user stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;
  bool get isSignedIn => currentUser != null;

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmail(String email, String password, String displayName) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        await credential.user!.updateDisplayName(displayName);
        await _createUserProfile(credential.user!);
        
        // Log analytics event
        await _firebaseService.logEvent('sign_up', {
          'method': 'email',
          'user_id': credential.user!.uid,
        });
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred during sign up');
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        await _updateLastActive(credential.user!.uid);
        
        // Log analytics event
        await _firebaseService.logEvent('login', {
          'method': 'email',
          'user_id': credential.user!.uid,
        });
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred during sign in');
    }
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      if (googleAuth.accessToken == null || googleAuth.idToken == null) {
        throw Exception('Failed to get Google authentication tokens');
      }
      
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken!,
        idToken: googleAuth.idToken!,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      
      if (userCredential.user != null) {
        await _createOrUpdateUserProfile(userCredential.user!);
        await _updateLastActive(userCredential.user!.uid);
        
        // Log analytics event
        await _firebaseService.logEvent('login', {
          'method': 'google',
          'user_id': userCredential.user!.uid,
        });
      }

      return userCredential;
    } catch (e) {
      throw Exception('Google sign in failed: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      
      // Log analytics event
      await _firebaseService.logEvent('logout', null);
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Password reset failed');
    }
  }

  // Update user profile
  Future<void> updateProfile({String? displayName, String? photoURL}) async {
    try {
      final user = currentUser;
      if (user == null) throw Exception('No user signed in');

      await user.updateDisplayName(displayName);
      await user.updatePhotoURL(photoURL);
      
      // Update Firestore profile
      await _firebaseService.users.doc(user.uid).update({
        'displayName': displayName ?? user.displayName,
        'photoUrl': photoURL ?? user.photoURL,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Profile update failed: $e');
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      final user = currentUser;
      if (user == null) throw Exception('No user signed in');

      // Delete user data from Firestore
      await _firebaseService.users.doc(user.uid).delete();
      
      // Delete user account
      await user.delete();
      
      // Log analytics event
      await _firebaseService.logEvent('account_deleted', {
        'user_id': user.uid,
      });
    } catch (e) {
      throw Exception('Account deletion failed: $e');
    }
  }

  // Get user profile
  Future<UserModel?> getUserProfile(String userId) async {
    try {
      final doc = await _firebaseService.users.doc(userId).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user profile: $e');
    }
  }

  // Create user profile in Firestore
  Future<void> _createUserProfile(User user) async {
    final userModel = UserModel(
      id: user.uid,
      email: user.email!,
      displayName: user.displayName ?? 'User',
      photoUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
      credits: 1000, // Initial credits
      totalEarnings: 0,
      totalBets: 0,
      winRate: 0,
      followedTeams: [],
      followedAthletes: [],
      achievements: [],
      createdAt: DateTime.now(),
      lastActive: DateTime.now(),
      isVerified: false,
      preferences: UserPreferences.defaultPreferences(),
    );

    await _firebaseService.users.doc(user.uid).set(userModel.toJson());
  }

  // Create or update user profile
  Future<void> _createOrUpdateUserProfile(User user) async {
    final doc = await _firebaseService.users.doc(user.uid).get();
    
    if (!doc.exists) {
      await _createUserProfile(user);
    } else {
      await _updateLastActive(user.uid);
    }
  }

  // Update last active timestamp
  Future<void> _updateLastActive(String userId) async {
    await _firebaseService.users.doc(userId).update({
      'lastActive': DateTime.now().toIso8601String(),
    });
  }

  // Handle Firebase Auth exceptions
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists for that email.';
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided for that user.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Try again later.';
      case 'operation-not-allowed':
        return 'This sign-in method is not allowed.';
      default:
        return 'An authentication error occurred: ${e.message}';
    }
  }
}
