import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:my_money/core/dto/user_profile.dart';

import 'package:my_money/core/service/api_service.dart';
import 'package:my_money/core/service/local_storage_service.dart';
import 'package:my_money/core/service/token_service.dart';

import 'package:my_money/service_locator.dart';

class AuthService extends ChangeNotifier {
  final TokenService _tokenService;
  final ApiService _apiService = getIt.get<ApiService>();
  final LocalStorageService _localStorageService = getIt
      .get<LocalStorageService>();

  AuthService(this._tokenService);

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  UserProfile? _userProfile;
  UserProfile? get userProfile => _userProfile;

  Future<void> initialize() async {
    _userProfile = _localStorageService.getUserProfile();
    _isLoggedIn = await checkToken();
    if (_isLoggedIn) {
      getProfile(); // Fetch fresh profile in background
    }
    _isLoading = false;

    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final accessToken = response.data['data']['accessToken']['token'];
        final refreshToken = response.data['data']['refreshToken']['token'];
        await _tokenService.saveAuthToken(accessToken);
        await _tokenService.saveRefreshToken(refreshToken);

        // Fetch profile
        final profileError = await getProfile();
        if (profileError != null) {
          return profileError;
        }

        _isLoggedIn = true;
        notifyListeners();
        return null;
      } else {
        String message = response.data['message'];
        return message;
      }
    } catch (e) {
      return 'An error occurred. Please try again.';
    }
  }

  Future<bool> checkToken() async {
    final refreshToken = await _tokenService.getRefreshToken();

    if (refreshToken == null) {
      return false;
    }

    final response = await _apiService.post(
      '/auth/check-token',
      data: {'token': refreshToken},
    );

    if (response.statusCode != 200) {
      return false;
    }

    return response.data['data'];
    // return true;
  }

  void logout() async {
    await _tokenService.deleteAuthToken();
    await _tokenService.deleteRefreshToken();
    await _localStorageService.clearUserProfile();
    _userProfile = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<String?> getProfile() async {
    try {
      final response = await _apiService.get('/profile');

      if (response.statusCode == 200) {
        final profileData = response.data['data'];
        _userProfile = UserProfile.fromJson(profileData);
        await _localStorageService.saveUserProfile(_userProfile!);
        notifyListeners();
        return null;
      } else {
        return response.data['message'];
      }
    } catch (e) {
      return 'Failed to fetch user profile.';
    }
  }

  Future<String?> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? gender,
    DateTime? dateOfBirth,
    String? avatarUrl,
  }) async {
    try {
      final formData = dio.FormData.fromMap({
        if (firstName != null) 'firstName': firstName,
        if (lastName != null) 'lastName': lastName,
        if (phoneNumber != null) 'phoneNumber': phoneNumber,
        if (gender != null) 'gender': gender,
        if (dateOfBirth != null) 'dateOfBirth': dateOfBirth.toIso8601String(),
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
      });

      final response = await _apiService.patch('/profile', data: formData);

      if (response.statusCode == 200) {
        final profileData = response.data['data'];
        _userProfile = UserProfile.fromJson(profileData);
        await _localStorageService.saveUserProfile(_userProfile!);
        notifyListeners();
        return null;
      } else {
        return response.data['message'] ?? 'Failed to update profile.';
      }
    } catch (e) {
      return 'An error occurred while updating profile.';
    }
  }
}
