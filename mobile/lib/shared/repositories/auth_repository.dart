import '../models/auth_models.dart';
import '../services/auth_api_service.dart';

class AuthRepository {
  const AuthRepository({
    required AuthApiService apiService,
  }) : _apiService = apiService;

  final AuthApiService _apiService;

  String get apiBaseUrl => _apiService.baseUrl;

  Future<AuthUser> register({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _apiService.register(
      fullName: fullName,
      email: email,
      password: password,
    );
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) {
    return _apiService.login(
      email: email,
      password: password,
    );
  }
}
