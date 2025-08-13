import 'package:itinera/features/auth/domain/entities/UserEntity.dart';

abstract class AuthRepository {
  Future<UserEntity> signUpWithEmail(String email, String password);
  Future<UserEntity> signInWithEmail(String email, String password);
  Future<UserEntity> signInWithGoogle();
  Future<void> signOut();
  Stream<UserEntity?> get currentUserStream;
}
