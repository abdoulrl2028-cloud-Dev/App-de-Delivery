import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<AuthResponse> call(String email, String password) async {
    if (email.isEmpty) {
      throw ValidationFailure(message: 'Email é obrigatório');
    }
    if (password.isEmpty) {
      throw ValidationFailure(message: 'Senha é obrigatória');
    }
    if (!_isValidEmail(email)) {
      throw ValidationFailure(message: 'Email inválido');
    }

    return repository.login(email, password);
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return regex.hasMatch(email);
  }
}
