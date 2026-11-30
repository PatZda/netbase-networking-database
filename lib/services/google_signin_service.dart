import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:http/http.dart' as http;

class GoogleSignInService {
  static final GoogleSignInService _instance = GoogleSignInService._internal();
  factory GoogleSignInService() => _instance;
  GoogleSignInService._internal();

  static const List<String> _scopes = [
    'https://www.googleapis.com/auth/drive.file',
  ];

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: _scopes,
  );

  GoogleSignInAccount? _currentUser;
  final StreamController<GoogleSignInAccount?> _userController =
      StreamController<GoogleSignInAccount?>.broadcast();

  // Getters
  GoogleSignInAccount? get currentUser => _currentUser;
  Stream<GoogleSignInAccount?> get userStream => _userController.stream;
  bool get isSignedIn => _currentUser != null;

  /// Initialize the service
  Future<void> initialize() async {
    try {
      // Listen to sign-in state changes
      _googleSignIn.onCurrentUserChanged.listen((GoogleSignInAccount? account) {
        _currentUser = account;
        _userController.add(account);
        if (account != null) {
          _storeUserCredentials(account);
        } else {
          _clearStoredCredentials();
        }
      });

      // Try to sign in silently with timeout to prevent hanging
      await _googleSignIn.signInSilently().timeout(
        Duration(seconds: 10),
        onTimeout: () {
          debugPrint('Google Sign In silent login timed out');
          return null;
        },
      );
    } catch (error) {
      debugPrint('Error initializing Google Sign In: $error');
      // Don't rethrow - allow app to continue without Google Sign In
    }
  }

  /// Sign in with Google
  Future<GoogleSignInAccount?> signIn() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account != null) {
        await _storeUserCredentials(account);
      }
      return account;
    } catch (error) {
      debugPrint('Error signing in: $error');
      throw GoogleSignInException('Failed to sign in: $error');
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _clearStoredCredentials();
    } catch (error) {
      debugPrint('Error signing out: $error');
      throw GoogleSignInException('Failed to sign out: $error');
    }
  }

  /// Disconnect account
  Future<void> disconnect() async {
    try {
      await _googleSignIn.disconnect();
      await _clearStoredCredentials();
    } catch (error) {
      debugPrint('Error disconnecting: $error');
      throw GoogleSignInException('Failed to disconnect: $error');
    }
  }

  /// Get authenticated HTTP client for API calls
  Future<http.Client?> getAuthenticatedClient() async {
    try {
      final GoogleSignInAccount? account =
          _currentUser ?? await _googleSignIn.signInSilently();
      if (account == null) {
        throw GoogleSignInException('User not signed in');
      }

      final GoogleSignInAuthentication auth = await account.authentication;
      if (auth.accessToken == null) {
        throw GoogleSignInException('Failed to get access token');
      }

      return _AuthenticatedClient(auth.accessToken!);
    } catch (error) {
      debugPrint('Error getting authenticated client: $error');
      throw GoogleSignInException('Failed to get authenticated client: $error');
    }
  }

  /// Get Drive API client
  Future<drive.DriveApi?> getDriveApi() async {
    try {
      final client = await getAuthenticatedClient();
      if (client == null) {
        throw GoogleSignInException('Failed to get authenticated client');
      }
      return drive.DriveApi(client);
    } catch (error) {
      debugPrint('Error getting Drive API: $error');
      throw GoogleSignInException('Failed to get Drive API: $error');
    }
  }

  /// Check if user has granted required permissions
  Future<bool> hasRequiredPermissions() async {
    try {
      final client = await getAuthenticatedClient();
      if (client == null) return false;

      final driveApi = drive.DriveApi(client);
      // Try to access Drive to verify permissions
      await driveApi.about.get($fields: 'user');
      return true;
    } catch (error) {
      debugPrint('Permission check failed: $error');
      return false;
    }
  }

  /// Request additional permissions if needed
  Future<bool> requestPermissions() async {
    try {
      // Sign out and sign in again to request new permissions
      await signOut();
      final account = await signIn();
      return account != null && await hasRequiredPermissions();
    } catch (error) {
      debugPrint('Error requesting permissions: $error');
      return false;
    }
  }

  /// Store user credentials securely
  Future<void> _storeUserCredentials(GoogleSignInAccount account) async {
    try {
      final auth = await account.authentication;
      await _secureStorage.write(key: 'google_user_id', value: account.id);
      await _secureStorage.write(
          key: 'google_user_email', value: account.email);
      await _secureStorage.write(
          key: 'google_user_name', value: account.displayName ?? '');
      if (auth.accessToken != null) {
        await _secureStorage.write(
            key: 'google_access_token', value: auth.accessToken!);
      }
      if (auth.idToken != null) {
        await _secureStorage.write(
            key: 'google_id_token', value: auth.idToken!);
      }
    } catch (error) {
      debugPrint('Error storing credentials: $error');
    }
  }

  /// Clear stored credentials
  Future<void> _clearStoredCredentials() async {
    try {
      await _secureStorage.delete(key: 'google_user_id');
      await _secureStorage.delete(key: 'google_user_email');
      await _secureStorage.delete(key: 'google_user_name');
      await _secureStorage.delete(key: 'google_access_token');
      await _secureStorage.delete(key: 'google_id_token');
    } catch (error) {
      debugPrint('Error clearing credentials: $error');
    }
  }

  /// Get stored user info
  Future<Map<String, String?>> getStoredUserInfo() async {
    try {
      return {
        'id': await _secureStorage.read(key: 'google_user_id'),
        'email': await _secureStorage.read(key: 'google_user_email'),
        'name': await _secureStorage.read(key: 'google_user_name'),
      };
    } catch (error) {
      debugPrint('Error getting stored user info: $error');
      return {};
    }
  }

  /// Refresh access token if needed
  Future<bool> refreshTokenIfNeeded() async {
    try {
      final account = _currentUser ?? await _googleSignIn.signInSilently();
      if (account == null) return false;

      final auth = await account.authentication;
      if (auth.accessToken != null) {
        await _storeUserCredentials(account);
        return true;
      }
      return false;
    } catch (error) {
      debugPrint('Error refreshing token: $error');
      return false;
    }
  }

  /// Dispose resources
  void dispose() {
    _userController.close();
  }
}

class _AuthenticatedClient extends http.BaseClient {
  final String accessToken;
  final http.Client _inner = http.Client();

  _AuthenticatedClient(this.accessToken);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $accessToken';
    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
  }
}

/// Custom exception for Google Sign In errors
class GoogleSignInException implements Exception {
  final String message;
  GoogleSignInException(this.message);

  @override
  String toString() => 'GoogleSignInException: $message';
}

/// Authentication status enum
enum GoogleAuthStatus {
  unknown,
  signedOut,
  signedIn,
  signingIn,
  error,
}

/// User authentication state
class GoogleAuthState {
  final GoogleAuthStatus status;
  final GoogleSignInAccount? user;
  final String? error;

  const GoogleAuthState({
    required this.status,
    this.user,
    this.error,
  });

  GoogleAuthState copyWith({
    GoogleAuthStatus? status,
    GoogleSignInAccount? user,
    String? error,
  }) {
    return GoogleAuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}
