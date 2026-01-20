import 'dart:convert';
import 'dart:io';
import 'package:api_test/core/local/local_data.dart';
import 'package:api_test/core/network_caller/endpoints.dart';
import 'package:api_test/core/network_caller/network_config.dart';
import 'package:flutter/foundation.dart';
import 'package:parentpatt/app/core/local/local_data.dart';
import 'package:parentpatt/app/core/network_caller/endpoints.dart';
import 'package:parentpatt/app/core/network_caller/network_config.dart';

/// UserService handles all user-related API calls
/// Provides methods for registration, authentication, and profile management
class UserService {
  static final UserService _instance = UserService._internal();

  final NetworkConfig _networkConfig = NetworkConfig();

  factory UserService() {
    return _instance;
  }

  UserService._internal();

  /// Register a new user (Parent)
  /// Returns user data if successful, null otherwise
  Future<Map<String, dynamic>?> registerUser({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final requestBody = {"email": email, "password": password, "role": role};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.signUp,
        jsonEncode(requestBody),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error registering user: $e');
      rethrow;
    }
  }

  /// Login user with email and password
  /// Stores token and role in local storage
  /// Returns true if login successful
  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final requestBody = {"email": email, "password": password};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.login,
        jsonEncode(requestBody),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        final data = response['data'] as Map<String, dynamic>;
        final token = data['token'] as String;
        final role = data['role'] as String;

        // Store token and role locally
        final localService = LocalService();
        await localService.setValue(PreferenceKey.token, token);
        await localService.setValue(PreferenceKey.role, role);

        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error logging in: $e');
      rethrow;
    }
  }

  /// Get current user profile
  /// Returns profile data if available
  Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.getProfile,
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        final userData = response['data'] as Map<String, dynamic>;

        // Return nested profile if available
        if (userData['profile'] != null) {
          return userData['profile'] as Map<String, dynamic>;
        }

        return userData;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching user profile: $e');
      rethrow;
    }
  }

  /// Update user profile with text fields and optional image
  /// Supports all profile fields
  Future<Map<String, dynamic>?> updateUserProfile({
    String? fullName,
    String? userName,
    String? about,
    String? nationality,
    String? location,
    String? phoneNumber,
    File? profileImage,
  }) async {
    try {
      final body = <String, dynamic>{};

      if (fullName != null && fullName.isNotEmpty) {
        body['fullName'] = fullName;
      }
      if (userName != null && userName.isNotEmpty) {
        body['userName'] = userName;
      }
      if (about != null && about.isNotEmpty) {
        body['about'] = about;
      }
      if (nationality != null && nationality.isNotEmpty) {
        body['nationality'] = nationality;
      }
      if (location != null && location.isNotEmpty) {
        body['location'] = location;
      }
      if (phoneNumber != null && phoneNumber.isNotEmpty) {
        body['phoneNumber'] = phoneNumber;
      }

      final jsonBody = jsonEncode(body);

      // Determine request method based on image
      final method = profileImage != null
          ? RequestMethod.MULTIPART_PUT
          : RequestMethod.PUT;

      final response = await _networkConfig.ApiRequestHandler(
        method,
        Urls.updateProfile,
        jsonBody,
        is_auth: true,
        imagePath: profileImage?.path ?? '',
        filePathName: 'image',
        dataPathName: 'data',
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error updating user profile: $e');
      rethrow;
    }
  }

  /// Setup initial user profile with kid and parent information
  /// Called after registration
  Future<Map<String, dynamic>?> setupProfile({
    required String fullName,
    required String userName,
    String? about,
    String? nationality,
    Map<String, dynamic>? kidData,
  }) async {
    try {
      final body = {
        "fullName": fullName,
        "userName": userName,
        if (about != null) "about": about,
        if (nationality != null) "nationality": nationality,
        if (kidData != null) "kid": kidData,
      };

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.setupProfile,
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error setting up profile: $e');
      rethrow;
    }
  }

  /// Get all users with optional role filter
  Future<Map<String, dynamic>?> getAllUsers({String? role}) async {
    try {
      String url = Urls.getAllUsers;
      if (role != null && role.isNotEmpty) {
        url += '?role=$role';
      }

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        url,
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching users: $e');
      rethrow;
    }
  }

  /// Get user by ID
  Future<Map<String, dynamic>?> getUserById(String userId) async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        '${Urls.getUserById}/$userId',
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching user: $e');
      rethrow;
    }
  }

  /// Verify OTP for email verification
  Future<bool> verifyOTP({required String email, required int otp}) async {
    try {
      final body = {"email": email, "otp": otp};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.verifyOTP,
        jsonEncode(body),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error verifying OTP: $e');
      rethrow;
    }
  }

  /// Resend OTP to email
  Future<bool> resendOTP(String email) async {
    try {
      final body = {"email": email};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.resebdOTP,
        jsonEncode(body),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error resending OTP: $e');
      rethrow;
    }
  }

  /// Change user password (requires old password)
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final body = {"oldPassword": oldPassword, "newPassword": newPassword};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.PUT,
        Urls.changePassword,
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error changing password: $e');
      rethrow;
    }
  }

  /// Initiate forgot password flow
  Future<bool> forgotPassword(String email) async {
    try {
      final body = {"email": email};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.forgotPassword,
        jsonEncode(body),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error in forgot password: $e');
      rethrow;
    }
  }

  /// Reset password with email and new password
  Future<bool> resetPassword({
    required String email,
    required String password,
  }) async {
    try {
      final body = {"email": email, "password": password};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.resetPassword,
        jsonEncode(body),
        is_auth: false,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error resetting password: $e');
      rethrow;
    }
  }

  /// Logout user - clears local data
  Future<void> logout() async {
    try {
      final localService = LocalService();
      await localService.clearUserData();
      debugPrint('User logged out successfully');
    } catch (e) {
      debugPrint('Error logging out: $e');
      rethrow;
    }
  }
}
