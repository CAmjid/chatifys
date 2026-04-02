import 'package:chatifys/service/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _setLoading(true);
    try {
      final credential = await _authService.signIn(email, password);
      return credential.user != null;
    } on FirebaseAuthException catch (e) {
      debugPrint('SIGN IN ERROR: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('SIGN IN ERROR: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> signUp(String name, String email, String password) async {
    _setLoading(true);
    try {
      final credential = await _authService.signUp(name, email, password);
      return credential.user != null;
    } on FirebaseAuthException catch (e) {
      debugPrint('SIGN UP ERROR: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('SIGN UP ERROR: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Future<bool> signInWithGoogle() async {
  //   _setLoading(true);
  //   try {
  //     final userCredential = await _authService.signInWithGoogle();
  //     return userCredential != null;
  //   } catch (e) {
  //     debugPrint('GOOGLE SIGN-IN ERROR: $e');
  //     return false;
  //   } finally {
  //     _setLoading(false);
  //   }
  // }

  Future<Map<String, String>> getProfile() async {
    return await _authService.getCurrentUserProfile();
  }

  Future<void> logout() async {
    _setLoading(true);
    try {
      await _authService.signOut();
    } catch (e) {
      debugPrint('LOGOUT ERROR: $e');
    } finally {
      _setLoading(false);
    }
  }
}
