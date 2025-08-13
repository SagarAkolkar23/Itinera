
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';

final class IsUserSignedIn {
  final AuthRepository _repo;
  const IsUserSignedIn(this._repo);

  Future<bool> call() async {
    final user = await _repo.currentUserStream.first;
    return user != null;
  }
}
