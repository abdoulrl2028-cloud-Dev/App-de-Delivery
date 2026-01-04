import 'package:app_delivery/features/auth/data/models/user_model.dart';

class AuthResponseModel {
  final String token;
  final String refreshToken;
  final UserModel user;
  final DateTime expiresAt;

  AuthResponseModel({
    required this.token,
    required this.refreshToken,
    required this.user,
    required this.expiresAt,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      user: UserModel.fromJson(json['user'] ?? {}),
      expiresAt: json['expiresAt'] != null
        ? DateTime.parse(json['expiresAt'])
        : DateTime.now().add(const Duration(hours: 24)),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'refreshToken': refreshToken,
      'user': user.toJson(),
      'expiresAt': expiresAt.toIso8601String(),
    };
  }

  bool get isTokenExpired => DateTime.now().isAfter(expiresAt);
}
