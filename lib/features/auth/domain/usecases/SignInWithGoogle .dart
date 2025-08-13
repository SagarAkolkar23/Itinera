
import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';

final class SignInWithGoogle {
  final AuthRepository _repo;
  const SignInWithGoogle(this._repo);

  Future<UserEntity> call() {
    return _repo.signInWithGoogle();
  }
}
