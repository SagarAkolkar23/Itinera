
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';

final class SignOut {
  final AuthRepository _repo;
  const SignOut(this._repo);

  Future<void> call() {
    return _repo.signOut();
  }
}
