import 'package:flutter/material.dart';
import 'package:my_money/presentation/features/auth/service/auth_service.dart';
import 'package:my_money/service_locator.dart';

class LoginViewModel extends ChangeNotifier {
  final _authService = getIt.get<AuthService>();
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  bool _isLogin = true;
  bool get isLogin => _isLogin;

  LoginViewModel();

  void setAuthMode(bool isLogin) {
    if (_isLogin != isLogin) {
      _isLogin = isLogin;
      _errorMessage = '';
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    String? message = await _authService.login(email, password);
    if (message != null) {
      _errorMessage = message;
    } else {
      _errorMessage = '';
    }

    _isLoading = false;
    notifyListeners();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }

    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    return null;
  }
}
