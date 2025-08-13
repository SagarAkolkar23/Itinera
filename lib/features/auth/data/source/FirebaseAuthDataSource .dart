import 'package:firebase_auth/firebase_auth.dart';
import 'package:itinera/features/auth/data/Model/UserModel.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class FirebaseAuthRemoteDataSource {
  Future<UserModel> signUpWithEmail(String email, String password);
  Future<UserModel> signInWithEmail(String email, String password);
  Future<UserModel> signInWithGoogle();
  Future<void> signOut();
  Stream<UserModel?> get currentUserStream;
}

class FirebaseAuthRemoteDataSourceImpl implements FirebaseAuthRemoteDataSource {
  final FirebaseAuth auth;
  final GoogleSignIn googleSignIn;

  FirebaseAuthRemoteDataSourceImpl(this.auth, this.googleSignIn);

  @override
  Future<UserModel> signUpWithEmail(String email, String password) async {
    final cred = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return UserModel.fromFirebaseUser(cred.user);
  }

  @override
  Future<UserModel> signInWithEmail(String email, String password) async {
    final cred = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return UserModel.fromFirebaseUser(cred.user);
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    final googleUser = await googleSignIn.signIn();
    final googleAuth = await googleUser!.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final userCred = await auth.signInWithCredential(credential);
    return UserModel.fromFirebaseUser(userCred.user);
  }

  @override
  Future<void> signOut() async {
    await auth.signOut();
    await googleSignIn.signOut();
  }

  @override
  Stream<UserModel?> get currentUserStream {
    return auth.authStateChanges().map(
      (user) => user != null ? UserModel.fromFirebaseUser(user) : null,
    );
  }
}
