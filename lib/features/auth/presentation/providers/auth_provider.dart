import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_delivery/core/network/dio_client.dart';
import 'package:app_delivery/core/storage/local_storage.dart';
import 'package:app_delivery/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:app_delivery/features/auth/data/repository/auth_repository_impl.dart';
import 'package:app_delivery/features/auth/domain/repository/auth_repository.dart';
import 'package:app_delivery/features/auth/domain/usecases/login_usecase.dart';
import 'package:app_delivery/features/auth/domain/usecases/register_usecase.dart';
import 'package:app_delivery/features/auth/domain/usecases/logout_usecase.dart';

// DataSources
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dio = ref.watch(dioClientProvider);
  return AuthRemoteDataSourceImpl(dio: dio);
});

// Repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final localStorage = ref.watch(localStorageProvider);
  return AuthRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localStorage: localStorage,
  );
});

// UseCases
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository: repository);
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return RegisterUseCase(repository: repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository: repository);
});

// Auth State
class AuthState {
  final bool isLoggedIn;
  final bool isLoading;
  final String? error;
  final AuthResponse? authResponse;

  AuthState({
    this.isLoggedIn = false,
    this.isLoading = false,
    this.error,
    this.authResponse,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    bool? isLoading,
    String? error,
    AuthResponse? authResponse,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      authResponse: authResponse ?? this.authResponse,
    );
  }
}

// Auth Provider
class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final LocalStorage localStorage;

  AuthNotifier({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.localStorage,
  }) : super(AuthState()) {
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final isLoggedIn = await localStorage.isLoggedIn();
    state = state.copyWith(isLoggedIn: isLoggedIn);
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await loginUseCase(email, password);
      state = state.copyWith(
        isLoggedIn: true,
        isLoading: false,
        authResponse: response,
        error: null,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await registerUseCase(name, email, password);
      state = state.copyWith(
        isLoggedIn: true,
        isLoading: false,
        authResponse: response,
        error: null,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    try {
      await logoutUseCase();
      state = AuthState();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final loginUseCase = ref.watch(loginUseCaseProvider);
  final registerUseCase = ref.watch(registerUseCaseProvider);
  final logoutUseCase = ref.watch(logoutUseCaseProvider);
  final localStorage = ref.watch(localStorageProvider);

  return AuthNotifier(
    loginUseCase: loginUseCase,
    registerUseCase: registerUseCase,
    logoutUseCase: logoutUseCase,
    localStorage: localStorage,
  );
});
