import 'dart:convert';
import 'package:api_test/core/network_caller/endpoints.dart';
import 'package:api_test/core/network_caller/network_config.dart';
import 'package:flutter/foundation.dart';


/// FamilyService handles all family management API calls
/// Provides methods for managing kids, parents, and caregivers
class FamilyService {
  static final FamilyService _instance = FamilyService._internal();

  final NetworkConfig _networkConfig = NetworkConfig();

  factory FamilyService() {
    return _instance;
  }

  FamilyService._internal();

  /// Get complete family information
  /// Returns kids, parents, and caregivers data
  Future<Map<String, dynamic>?> getFamily() async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.getFamily,
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching family: $e');
      rethrow;
    }
  }

  /// Get dashboard overview for parents
  Future<Map<String, dynamic>?> getDashboardOverview() async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.getDashboardOverview,
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching dashboard overview: $e');
      rethrow;
    }
  }

  /// Add a new kid to family
  /// Requires kid details including email, password, and personal information
  Future<Map<String, dynamic>?> addKid({
    required String email,
    required String password,
    required String fullName,
    required String nationality,
    required String documentID,
    required DateTime birthDate,
    required String gender,
    String? schoolName,
    String? gradeLevel,
  }) async {
    try {
      final body = {
        "email": email,
        "password": password,
        "fullName": fullName,
        "nationality": nationality,
        "documentID": documentID,
        "birthDate": birthDate.toIso8601String(),
        "gender": gender,
        if (schoolName != null) "schoolName": schoolName,
        if (gradeLevel != null) "gradeLevel": gradeLevel,
      };

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.addKid,
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error adding kid: $e');
      rethrow;
    }
  }

  /// Add a parent/guardian to family
  /// Requires parent email, name, and relation
  Future<Map<String, dynamic>?> addParent({
    required String email,
    required String fullName,
    required String relation,
  }) async {
    try {
      final body = {"email": email, "fullName": fullName, "relation": relation};

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.addParent,
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error adding parent: $e');
      rethrow;
    }
  }

  /// Add a caregiver to family with specific permissions
  Future<Map<String, dynamic>?> addCareGiver({
    required String email,
    required String fullName,
    required String relation,
    bool careGiveViewPermission = false,
    bool careGiverAddActivityPermission = false,
    bool careGiverEditActivityPermission = false,
    bool careGiverMakePaymentsPermission = false,
  }) async {
    try {
      final body = {
        "email": email,
        "fullName": fullName,
        "relation": relation,
        "careGiveViewPermission": careGiveViewPermission,
        "careGiverAddActivityPermission": careGiverAddActivityPermission,
        "careGiverEditActivityPermission": careGiverEditActivityPermission,
        "careGiverMakePaymentsPermission": careGiverMakePaymentsPermission,
      };

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.POST,
        Urls.addCareGiver,
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error adding caregiver: $e');
      rethrow;
    }
  }

  /// Edit caregiver permissions
  Future<bool> editCareGiverPermission({
    required String careGiverId,
    bool careGiveViewPermission = false,
    bool careGiverAddActivityPermission = false,
    bool careGiverEditActivityPermission = false,
    bool careGiverMakePaymentsPermission = false,
  }) async {
    try {
      final body = {
        "careGiveViewPermission": careGiveViewPermission,
        "careGiverAddActivityPermission": careGiverAddActivityPermission,
        "careGiverEditActivityPermission": careGiverEditActivityPermission,
        "careGiverMakePaymentsPermission": careGiverMakePaymentsPermission,
      };

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.PUT,
        '${Urls.editCareGiverPermission}/$careGiverId',
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      debugPrint('Error editing caregiver permissions: $e');
      rethrow;
    }
  }

  /// Get all kids in family
  Future<List<Map<String, dynamic>>?> getKids() async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        Urls.getKidsProfile,
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        final data = response['data'] as dynamic;
        if (data is List) {
          return List<Map<String, dynamic>>.from(
            data.map((item) => item as Map<String, dynamic>),
          );
        }
        return null;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching kids: $e');
      rethrow;
    }
  }

  /// Get single kid profile by ID
  Future<Map<String, dynamic>?> getKidById(String kidId) async {
    try {
      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.GET,
        '${Urls.getSingleKid}/$kidId',
        null,
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching kid: $e');
      rethrow;
    }
  }

  /// Update kid profile
  Future<Map<String, dynamic>?> updateKidProfile({
    required String kidId,
    String? fullName,
    String? nationality,
    String? documentID,
    DateTime? birthDate,
    String? gender,
    String? schoolName,
    String? gradeLevel,
  }) async {
    try {
      final body = <String, dynamic>{};

      if (fullName != null) body['fullName'] = fullName;
      if (nationality != null) body['nationality'] = nationality;
      if (documentID != null) body['documentID'] = documentID;
      if (birthDate != null) body['birthDate'] = birthDate.toIso8601String();
      if (gender != null) body['gender'] = gender;
      if (schoolName != null) body['schoolName'] = schoolName;
      if (gradeLevel != null) body['gradeLevel'] = gradeLevel;

      final response = await _networkConfig.ApiRequestHandler(
        RequestMethod.PUT,
        '${Urls.updateKidProfile}/$kidId',
        jsonEncode(body),
        is_auth: true,
      );

      if (response != null && response['success'] == true) {
        return response['data'] as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      debugPrint('Error updating kid profile: $e');
      rethrow;
    }
  }
}
