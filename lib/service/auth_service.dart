import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? get currentUser => _auth.currentUser;
  String? get currentUserId => _auth.currentUser?.uid;

  Future<UserCredential> signIn(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Sign in failed');
    }
  }

  Future<UserCredential> signUp(
    String name,
    String email,
    String password,
  ) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    await _firestore.collection('users').doc(credential.user!.uid).set({
      'uid': credential.user!.uid,
      'name': name.trim(),
      'email': email.trim(),
      'photoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return credential;
  }

  // Future<UserCredential?> signInWithGoogle() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
  //     if (googleUser == null) return null;

  //     final googleAuth = googleUser.authentication;

  //     final credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth.accessToken,
  //       idToken: googleAuth.idToken,
  //     );

  //     final userCredential = await _auth.signInWithCredential(credential);

  //     final user = userCredential.user;

  //     if (user != null) {
  //       await _firestore.collection('users').doc(user.uid).set({
  //         'uid': user.uid,
  //         'name': user.displayName ?? '',
  //         'email': user.email ?? '',
  //         'photoUrl': user.photoURL ?? '',
  //         'createdAt': FieldValue.serverTimestamp(),
  //       }, SetOptions(merge: true));
  //     }

  //     return userCredential;
  //   } catch (e) {
  //     throw Exception('Google sign-in failed');
  //   }
  // }

  Future<Map<String, String>> getCurrentUserProfile() async {
    final uid = currentUserId;
    if (uid == null) return {};

    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return {};

    final data = doc.data()!;
    return {
      'name': data['name'] ?? '',
      'email': data['email'] ?? '',
      'photoUrl': data['photoUrl'] ?? '',
    };
  }

  Future<void> deleteUser(String userId) async {
    try {
      await _firestore.collection('users').doc(userId).delete();
      final chatrooms = await _firestore.collection('chatroom').get();
      for (var room in chatrooms.docs) {
        if (room.id.contains(userId)) {
          final messages = await room.reference.collection('messages').get();
          for (var msg in messages.docs) {
            await msg.reference.delete();
          }
          await room.reference.delete();
        }
      }
      print('User and related messages deleted successfully');
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      // await _googleSignIn.disconnect();
    } catch (_) {}

    // await _googleSignIn.signOut();
    await FirebaseAuth.instance.signOut();
  }
}
