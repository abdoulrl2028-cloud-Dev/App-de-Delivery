import 'package:app_delivery/core/errors/failure.dart';
import 'package:app_delivery/features/auth/domain/repository/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase({required this.repository});

  Future<AuthResponse> call(String name, String email, String password) async {
    if (name.isEmpty) {
      throw ValidationFailure(message: 'Nome é obrigatório');
    }
    if (email.isEmpty) {
      throw ValidationFailure(message: 'Email é obrigatório');
    }
    if (password.isEmpty) {
      throw ValidationFailure(message: 'Senha é obrigatória');
    }
    if (!_isValidEmail(email)) {
      throw ValidationFailure(message: 'Email inválido');
    }
    if (password.length < 6) {
      throw ValidationFailure(message: 'Senha deve ter no mínimo 6 caracteres');
    }
    if (name.length < 3) {
      throw ValidationFailure(message: 'Nome deve ter no mínimo 3 caracteres');
    }

    return repository.register(name, email, password);
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return regex.hasMatch(email);
  }
}
