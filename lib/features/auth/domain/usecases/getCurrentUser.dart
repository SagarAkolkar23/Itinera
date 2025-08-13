import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';
final class GetCurrentUser {
  final AuthRepository _repo;
  const GetCurrentUser(this._repo);

  
  Future<UserEntity?> call() async {
    try {
      final user = await _repo.currentUserStream.first;
      return user;
    } catch (e) {
      rethrow;
    }
  }
}
