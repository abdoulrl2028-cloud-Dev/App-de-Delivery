import 'package:app_delivery/core/errors/exceptions.dart';
import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/core/storage/local_storage.dart';
import 'package:app_delivery/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:app_delivery/features/auth/data/models/user_model.dart';
import 'package:app_delivery/features/auth/domain/entities/user.dart';
import 'package:app_delivery/features/auth/domain/repository/auth_repository.dart';
import 'package:dio/dio.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final LocalStorage localStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localStorage,
  });

  @override
  Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login(email, password);
      
      await localStorage.saveToken(response.token);
      await localStorage.saveRefreshToken(response.refreshToken);
      await localStorage.saveUserId(response.user.id);
      await localStorage.saveUserEmail(response.user.email);
      await localStorage.setLoggedIn(true);

      return AuthResponse(
        token: response.token,
        refreshToken: response.refreshToken,
        user: response.user,
      );
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao fazer login',
        statusCode: e.response?.statusCode,
      );
    } on UnauthorizedException catch (e) {
      throw UnauthorizedFailure(message: e.message);
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<AuthResponse> register(String name, String email, String password) async {
    try {
      final response = await remoteDataSource.register(name, email, password);
      
      await localStorage.saveToken(response.token);
      await localStorage.saveRefreshToken(response.refreshToken);
      await localStorage.saveUserId(response.user.id);
      await localStorage.saveUserEmail(response.user.email);
      await localStorage.setLoggedIn(true);

      return AuthResponse(
        token: response.token,
        refreshToken: response.refreshToken,
        user: response.user,
      );
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao registrar',
        statusCode: e.response?.statusCode,
      );
    } on ValidationException catch (e) {
      throw ValidationFailure(message: e.message);
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
      await localStorage.clearToken();
      await localStorage.setLoggedIn(false);
    } catch (e) {
      await localStorage.clearToken();
      await localStorage.setLoggedIn(false);
    }
  }

  @override
  Future<User> getUserProfile() async {
    try {
      final user = await remoteDataSource.getUserProfile();
      return user;
    } on DioException catch (e) {
      throw ServerFailure(
        message: e.message ?? 'Erro ao buscar perfil',
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw UnknownFailure(message: 'Erro desconhecido: $e');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await localStorage.isLoggedIn();
  }

  @override
  Future<void> saveAuthData(AuthResponse response) async {
    await localStorage.saveToken(response.token);
    await localStorage.saveRefreshToken(response.refreshToken);
    await localStorage.saveUserId(response.user.id);
    await localStorage.saveUserEmail(response.user.email);
    await localStorage.setLoggedIn(true);
  }

  @override
  Future<void> clearAuthData() async {
    await localStorage.clearToken();
    await localStorage.setLoggedIn(false);
  }
}
