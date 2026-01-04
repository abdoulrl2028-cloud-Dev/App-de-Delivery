import 'package:dio/dio.dart';
import 'package:app_delivery/core/network/api_endpoints.dart';
import 'package:app_delivery/features/auth/data/models/auth_response_model.dart';
import 'package:app_delivery/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> register(String name, String email, String password);
  Future<void> logout();
  Future<UserModel> getUserProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      return AuthResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthResponseModel> register(String name, String email, String password) async {
    try {
      final response = await dio.post(
        ApiEndpoints.register,
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      return AuthResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post(ApiEndpoints.logout);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> getUserProfile() async {
    try {
      final response = await dio.get(ApiEndpoints.getUserProfile);
      return UserModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
