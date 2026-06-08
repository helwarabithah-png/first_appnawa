import 'package:get_storage/get_storage.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _userKey = 'user_data';
  static const String _tokenKey = 'auth_token';
  
  final GetStorage _storage = GetStorage();

  // Mock user database (in real app, this would be API)
  static final List<Map<String, String>> _userDatabase = [];

  // Register new user
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 800));

      // Validate input
      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        throw 'All fields are required';
      }

      if (!email.contains('@')) {
        throw 'Invalid email format';
      }

      if (password.length < 6) {
        throw 'Password must be at least 6 characters';
      }

      // Check if user already exists
      final exists = _userDatabase.any((user) => user['email'] == email);
      if (exists) {
        throw 'Email already registered';
      }

      // Create user
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      );

      // Save to mock database
      _userDatabase.add({
        'email': email,
        'password': password, // In real app, use hashed password
        'user': user.toJson().toString(),
      });

      // Save user to local storage
      await _storage.write(_userKey, user.toJson());
      await _storage.write(_tokenKey, 'mock_token_${user.id}');

      return true;
    } catch (e) {
      rethrow;
    }
  }

  // Login user
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 800));

      // Validate input
      if (email.isEmpty || password.isEmpty) {
        throw 'Email and password are required';
      }

      // Check credentials
      final userRecord = _userDatabase.firstWhere(
        (user) => user['email'] == email,
        orElse: () => {},
      );

      if (userRecord.isEmpty) {
        throw 'User not found';
      }

      if (userRecord['password'] != password) {
        throw 'Invalid password';
      }

      // Create user from stored data
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: email.split('@')[0],
        email: email,
      );

      // Save user to local storage
      await _storage.write(_userKey, user.toJson());
      await _storage.write(_tokenKey, 'mock_token_${user.id}');

      return user;
    } catch (e) {
      rethrow;
    }
  }

  // Get current user
  User? getCurrentUser() {
    try {
      final userData = _storage.read(_userKey);
      if (userData == null) return null;
      return User.fromJson(Map<String, dynamic>.from(userData));
    } catch (e) {
      return null;
    }
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _storage.read(_tokenKey) != null;
  }

  // Update user profile
  Future<bool> updateProfile({
    required String name,
    String? phone,
    String? profileImage,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 600));

      final currentUser = getCurrentUser();
      if (currentUser == null) {
        throw 'User not found';
      }

      final updatedUser = currentUser.copyWith(
        name: name,
        phone: phone,
        profileImage: profileImage,
      );

      await _storage.write(_userKey, updatedUser.toJson());
      return true;
    } catch (e) {
      rethrow;
    }
  }

  // Logout user
  Future<bool> logout() async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      await _storage.remove(_userKey);
      await _storage.remove(_tokenKey);
      return true;
    } catch (e) {
      rethrow;
    }
  }

  // Delete account
  Future<bool> deleteAccount() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final user = getCurrentUser();
      if (user != null) {
        _userDatabase.removeWhere((u) => u['email'] == user.email);
      }
      await logout();
      return true;
    } catch (e) {
      rethrow;
    }
  }
}
