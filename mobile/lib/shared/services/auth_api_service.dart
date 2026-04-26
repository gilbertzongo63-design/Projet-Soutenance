import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/auth_models.dart';
import 'backend_api_service.dart';

class AuthApiService {
  AuthApiService({
    http.Client? client,
    String? baseUrl,
  })  : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? BackendApiService.resolveBaseUrl();

  final http.Client _client;
  final String _baseUrl;

  String get baseUrl => _baseUrl;

  Future<AuthUser> register({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _post(
      '/api/auth/register',
      body: {
        'full_name': fullName,
        'email': email,
        'password': password,
      },
    );
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) {
    return _post(
      '/api/auth/login',
      body: {
        'email': email,
        'password': password,
      },
    );
  }

  Future<AuthUser> _post(
    String path, {
    required Map<String, dynamic> body,
  }) async {
    final uri = Uri.parse('$_baseUrl$path');
    try {
      final response = await _client.post(
        uri,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthApiException(
          (json['detail'] as String?) ??
              'Le backend a repondu avec le code ${response.statusCode}.',
        );
      }
      return AuthUser.fromJson(json);
    } on http.ClientException catch (error) {
      throw AuthApiException(
        'Connexion impossible vers $_baseUrl. Detail: ${error.message}',
      );
    } on Exception catch (error) {
      throw AuthApiException(
        'Authentification indisponible sur $_baseUrl. Detail: $error',
      );
    }
  }
}

class AuthApiException implements Exception {
  const AuthApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
