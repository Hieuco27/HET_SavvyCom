import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:het_app/core/result.dart';

class UserRepository {
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => _firebaseAuth.currentUser;
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<Result<UserCredential>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return Result<UserCredential>.failure(
          message: 'Google sign-in was cancelled',
        );
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(credential);

      return Result<UserCredential>.success(data: userCredential);
    } catch (e) {
      // TODO: map error code to user friendly message if needed
      return Result<UserCredential>.failure(
        message: e.toString(),
      );
    }
  }

  Future<Result<void>> signOut() async {
    try {
      await Future.wait(<Future<void>>[
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);

      return Result<void>.success();
    } catch (e) {
      // TODO: map error code to user friendly message if needed
      return Result<void>.failure(
        message: 'Sign out failed: ${e.toString()}',
      );
    }
  }
}