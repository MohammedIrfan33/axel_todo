import 'package:go_router/go_router.dart';
import 'package:todo/featurs/auth/presentation/pages/login_page.dart';
import 'package:todo/featurs/auth/presentation/pages/reg_page.dart';
import 'package:todo/featurs/home/presentation/page/todo_page.dart';
import 'package:todo/featurs/root/pages/root_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    
    routes: [
       GoRoute(
        path: '/',
        builder: (context, state) => RootPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegistrationPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: '/todo',
        builder: (context, state) => const TodoPage(),
      ),
      
    ],
  );
}
