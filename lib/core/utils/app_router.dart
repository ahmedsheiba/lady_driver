
import 'package:go_router/go_router.dart';
import 'package:lady_driver/features/auth/presentation/views/login_view.dart';
import 'package:lady_driver/splash_view.dart';

abstract class AppRouter {
  static const kLoginView = '/kLoginView';
  static const kSplachView = '/kSplachView';


  static final router = GoRouter(
    initialLocation: kSplachView,
    routes: [

      GoRoute(
        path: kSplachView,
        builder: (context, state) => const SplashView(),
      ),
      
      
      GoRoute(
        path: kLoginView,
        builder: (context, state) => const LoginView(),
      ),
      
    ],
  );
}