import 'package:go_router/go_router.dart';
import 'package:itinera/SplashScreen.dart';
import 'package:itinera/features/auth/presentation/screen/LoginScreen.dart';
import 'package:itinera/features/auth/presentation/screen/SignUpScreen.dart';
import 'package:itinera/features/dashboard/presentation/screen/HomeScreen.dart';

class AppRoutes {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashScreen()),
      GoRoute(path: '/LoginScreen', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/SignUpScreen', builder: (context, state) => SignUpScreen()),
      GoRoute(path: '/HomeScreen', builder: (context, state) => HomeScreen()),
    ],
  );
}
