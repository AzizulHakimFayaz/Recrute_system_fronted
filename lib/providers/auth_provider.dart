import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool get isAuthenticated => _currentUser != null;

  AuthProvider() {
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    _setLoading(true);
    try {
      final token = await _storage.read(key: 'jwt_token');
      if (token != null) {
        // In a real app, you might want to fetch user details using this token here
        // For now, we will just assume logged in, though ideally we'd reconstruct the User
        // or have an endpoint to get the current user. Since we only have login/register,
        // we'll just set a dummy user with the token to indicate authentication.
        
        // Let's also read stored user details to re-hydrate the User model if possible
        final userIdStr = await _storage.read(key: 'user_id');
        final email = await _storage.read(key: 'user_email');
        final role = await _storage.read(key: 'user_role');
        final fullName = await _storage.read(key: 'user_fullname');

        if (userIdStr != null && email != null && role != null && fullName != null) {
           _currentUser = User(
             id: int.parse(userIdStr),
             fullName: fullName,
             email: email,
             role: role,
             token: token,
           );
        } else {
           _currentUser = User(id: 0, fullName: 'Unknown', email: 'unknown', role: 'UNKNOWN', token: token);
        }
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register(String fullName, String email, String password, String role) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final user = await _authService.register(
        fullName: fullName,
        email: email,
        password: password,
        role: role,
      );
      
      await _saveUserSession(user);
      _currentUser = user;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final user = await _authService.login(
        email: email,
        password: password,
      );
      
      await _saveUserSession(user);
      _currentUser = user;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    _currentUser = null;
    notifyListeners();
  }

  Future<void> _saveUserSession(User user) async {
    if (user.token != null) {
      await _storage.write(key: 'jwt_token', value: user.token);
    }
    await _storage.write(key: 'user_id', value: user.id.toString());
    await _storage.write(key: 'user_email', value: user.email);
    await _storage.write(key: 'user_role', value: user.role);
    await _storage.write(key: 'user_fullname', value: user.fullName);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
