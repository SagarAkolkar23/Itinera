import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:itinera/features/auth/domain/entities/UserEntity.dart';
import 'package:itinera/features/auth/presentation/provider/AuthProvider.dart';

class AuthState {
  final bool isLoading;
  final UserEntity? user;
  final String? error;

  AuthState({required this.isLoading, required this.user, required this.error});

  factory AuthState.initial() {
    return AuthState(isLoading: false, user: null, error: null);
  }

  AuthState copyWith({bool? isLoading, UserEntity? user, String? error}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}


class AuthController extends StateNotifier<AuthState> {
  final Ref ref;
  AuthController(this.ref) : super(AuthState.initial());

  Future<void> signUpWithEmail(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final signUpWithEmail = ref.read(signUpWithEmailProvider);

    try {
      final user = await signUpWithEmail(email, password);
      state = state.copyWith(isLoading: false, user: user);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final signInWithEmail = ref.read(signInWithEmailProvider);

    try {
      final user = await signInWithEmail(email, password);
      state = state.copyWith(isLoading: false, user: user);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);
    final signInWithGoogle = ref.read(signInWithGoogleProvider);

    try {
      final user = await signInWithGoogle();
      state = state.copyWith(isLoading: false, user: user);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true, error: null);
    final signOut = ref.read(signOutProvider);

    try {
      await signOut();
      state = AuthState.initial();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> checkAuthStatus() async {
    try {
      final isSignedIn = await ref.read(isUserSignedInProvider)();
      if (isSignedIn) {
        final user = await ref.read(getCurrentUserProvider)();
        state = state.copyWith(user: user);
      }
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    return AuthController(ref);
  },
);
