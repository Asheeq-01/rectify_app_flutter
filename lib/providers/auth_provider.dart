import 'package:flutter/foundation.dart';
import 'package:vehicle_sharing/models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  // Sample users for verification (in production, this would be from API/database)
  final Map<String, String> _users = {
    'admin': 'admin123',
    'user1': 'password123',
    'john': 'john123',
    'test': 'test123',
  };

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Login with username and password verification
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Validation
    if (username.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (username.length < 3) {
      _errorMessage = 'Username must be at least 3 characters';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (password.length < 6) {
      _errorMessage = 'Password must be at least 6 characters';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Verify username and password
    if (_users.containsKey(username.toLowerCase())) {
      if (_users[username.toLowerCase()] == password) {
        // Successful login
        _currentUser = User(
          id: 'user_${DateTime.now().millisecondsSinceEpoch}',
          email: '$username@rentify.com',
          name: username,
          createdAt: DateTime.now(),
          isOwner: username == 'admin',
          rating: 4.8,
          reviewCount: 24,
        );

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Incorrect password';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } else {
      _errorMessage = 'Username not found';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Sign up with username and password
  Future<bool> signUp({
    required String username,
    required String password,
    required String name,
    String? phoneNumber,
    String? email,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Validation
    if (username.isEmpty || password.isEmpty || name.isEmpty) {
      _errorMessage = 'Please fill in all required fields';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (username.length < 3) {
      _errorMessage = 'Username must be at least 3 characters';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (_users.containsKey(username.toLowerCase())) {
      _errorMessage = 'Username already exists';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (password.length < 6) {
      _errorMessage = 'Password must be at least 6 characters';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Add new user
    _users[username.toLowerCase()] = password;

    // Don't auto-login after signup - user needs to login manually
    // _currentUser is not set here, so user stays logged out

    _isLoading = false;
    notifyListeners();
    return true;
  }

  // Logout
  void logout() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Update user profile
  void updateUser(User updatedUser) {
    _currentUser = updatedUser;
    notifyListeners();
  }
}
