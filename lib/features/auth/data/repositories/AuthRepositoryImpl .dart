import 'package:itinera/features/auth/data/source/FirebaseAuthDataSource%20.dart';
import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserEntity> signUpWithEmail(String email, String password) {
    return remote.signUpWithEmail(email, password);
  }

  @override
  Future<UserEntity> signInWithEmail(String email, String password) {
    return remote.signInWithEmail(email, password);
  }

  @override
  Future<UserEntity> signInWithGoogle() {
    return remote.signInWithGoogle();
  }

  @override
  Future<void> signOut() {
    return remote.signOut();
  }

  @override
  Stream<UserEntity?> get currentUserStream {
    return remote.currentUserStream;
  }
}
