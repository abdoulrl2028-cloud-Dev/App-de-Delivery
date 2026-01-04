import 'package:app_delivery/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(String email, String password);
  Future<AuthResponse> register(String name, String email, String password);
  Future<void> logout();
  Future<User> getUserProfile();
  Future<bool> isLoggedIn();
  Future<void> saveAuthData(AuthResponse response);
  Future<void> clearAuthData();
}

class AuthResponse {
  final String token;
  final String refreshToken;
  final User user;

  AuthResponse({
    required this.token,
    required this.refreshToken,
    required this.user,
  });
}
