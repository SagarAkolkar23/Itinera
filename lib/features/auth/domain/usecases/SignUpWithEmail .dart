// lib/features/auth/domain/usecases/sign_up_with_email.dart
import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';


final class SignUpWithEmail {
  final AuthRepository _repo;
  const SignUpWithEmail(this._repo);

  Future<UserEntity> call(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      throw ArgumentError('Email and password must not be empty');
    }
    return _repo.signUpWithEmail(email, password);
  }
}
