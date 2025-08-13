import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';

final class SignInWithEmail {
  final AuthRepository _repo;
  const SignInWithEmail(this._repo);

  Future<UserEntity> call(String email, String password) {
    print("In UseCases");
    if (email.isEmpty || password.isEmpty) {
      throw ArgumentError('Email and password must not be empty');
    }
    return _repo.signInWithEmail(email, password);
  }
}
