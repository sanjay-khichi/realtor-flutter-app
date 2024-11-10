import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:realtordirectory/common/showloader.dart';
import 'package:realtordirectory/common/widgets/toast.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

enum AuthStatus { initial, loading, success, error }

class LoginViewModel extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
   List<String> scopes = <String>['email'];


  
  // Controllers
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  // State variables
  bool _isPasswordObsecure = true;
  AuthStatus _status = AuthStatus.initial;
  String? _errorMessage;
  
  // Getters
  bool get isPasswordObsecure => _isPasswordObsecure;
  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;
  
  // Methods
  void toggleObSecure() {
    _isPasswordObsecure = !_isPasswordObsecure;
    notifyListeners();
  }

  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _status = AuthStatus.error;
    _errorMessage = message;
    notifyListeners();
  }

  void _setSuccess() {
    _status = AuthStatus.success;
    _errorMessage = null;
    notifyListeners();
  }

  // Email/Password Sign In
  Future<bool> signInWithEmailPassword() async {
    showLoader();
    print("=======credential=");
    if (userNameController.text.isEmpty || passwordController.text.isEmpty) {
      print(userNameController.text);
      print(passwordController.text);
      print("=======credential=");
      _setError('Please fill in all fields');
      closeLoader();
      return false;
    }

    try {
      _setLoading();
      final credential = await _auth.signInWithEmailAndPassword(
        email: userNameController.text.trim(),
        password: passwordController.text,
      );

      print(credential);
      
      if (credential.user != null) {
        _setSuccess();
        return true;
      }
      closeLoader();
      return false;
    } on FirebaseAuthException catch (e) {
      closeLoader();
      print("---------e-----");
      print(e.toString());
      String message = 'An error occurred';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
        showToast(message);
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
        showToast(message);

      } else if(e.code == "invalid-credential"){
        message = 'user id or password is wrong';
        showToast(message);
      }
      else{
        print("==============messae");
        print(e.code);
        print(message);
        showToast(message);
      }
      _setError(message);
      return false;
    } catch (e) {
      closeLoader();
      showToast('An unexpected error occurred');
      _setError('An unexpected error occurred');
      return false;
    }
  }

  // Google Sign In
  Future<bool> signInWithGoogle() async {
    try {
      print("================");
      showLoader();
      _setLoading();
      final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: scopes);
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      print("========googleUser===");
      print(googleUser);
      if (googleUser == null) {
        closeLoader();
        _setError('Google sign in was cancelled');
        return false;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      print("========credential======");
      print(credential);

      final userCredential = await _auth.signInWithCredential(credential);
      print("========userCredential");
      print(userCredential.user);
      if (userCredential.user != null) {
        _setSuccess();
        return true;
      }
      closeLoader();
      return false;
    } catch (e) {
      print("=========e");
      print(e);
      closeLoader();
      _setError('Failed to sign in with Google');
      return false;
    }
  }

  // Apple Sign In
  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<bool> signInWithApple() async {
    try {
      _setLoading();

      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      // final appleCredential = await SignInWithApple.getAppleIDCredential(
      //   scopes: [
      //     AppleIDAuthorizationScopes.email,
      //     AppleIDAuthorizationScopes.fullName,
      //   ],
      //   nonce: nonce,
      // );

      final oauthCredential = OAuthProvider("apple.com").credential(
        // idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
      );

      final userCredential = await _auth.signInWithCredential(oauthCredential);
      if (userCredential.user != null) {
        _setSuccess();
        return true;
      }
      return false;
    } catch (e) {
      _setError('Failed to sign in with Apple');
      return false;
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
