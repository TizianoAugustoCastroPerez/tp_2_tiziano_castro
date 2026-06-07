import 'package:go_router/go_router.dart';
import '../../screens/dataScreen.dart';
import '../../screens/resultScreen.dart';
import '../../screens/loginScreen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/data', builder: (context, state) =>  DataScreen()),
    GoRoute(path: '/result', builder: (context, state) => const ResultScreen()),
  ],
);