import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:itinera/features/auth/data/repositories/AuthRepositoryImpl%20.dart';
import 'package:itinera/features/auth/data/source/FirebaseAuthDataSource%20.dart';
import 'package:itinera/features/auth/domain/repositories/AuthRepository.dart';
import 'package:itinera/features/auth/domain/usecases/IsUserSignedIn.dart';
import 'package:itinera/features/auth/domain/usecases/SignInWithEmail.dart';
import 'package:itinera/features/auth/domain/usecases/SignInWithGoogle%20.dart';
import 'package:itinera/features/auth/domain/usecases/SignOut%20.dart';
import 'package:itinera/features/auth/domain/usecases/SignUpWithEmail%20.dart';
import 'package:itinera/features/auth/domain/usecases/getCurrentUser.dart';


final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    FirebaseAuthRemoteDataSourceImpl(
      FirebaseAuth.instance, 
      GoogleSignIn()
      ),
  ); 
});


final signUpWithEmailProvider = Provider<SignUpWithEmail>((ref) {
  return SignUpWithEmail(ref.read(authRepositoryProvider));
});

final signInWithEmailProvider = Provider<SignInWithEmail>((ref) {
  return SignInWithEmail(ref.read(authRepositoryProvider));
});

final signInWithGoogleProvider = Provider<SignInWithGoogle>((ref) {
  return SignInWithGoogle(ref.read(authRepositoryProvider));
});

final signOutProvider = Provider<SignOut>((ref) {
  return SignOut(ref.read(authRepositoryProvider));
});

final getCurrentUserProvider = Provider<GetCurrentUser>((ref) {
  return GetCurrentUser(ref.read(authRepositoryProvider));
});

final isUserSignedInProvider = Provider<IsUserSignedIn>((ref) {
  return IsUserSignedIn(ref.read(authRepositoryProvider));
});
