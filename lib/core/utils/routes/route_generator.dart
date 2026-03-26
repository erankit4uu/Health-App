import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_habit_assistant/features/auth/presentation/pages/register_page.dart';
import 'package:health_habit_assistant/features/home/presentation/home_screen.dart';
import 'package:health_habit_assistant/features/home/presentation/pages/main_screen.dart';

import '../../../features/auth/presentation/pages/login_page.dart';


class RouteGenerator {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String doctors = '/doctors';
  static const String family = '/family';
  static const String visitHistory = '/visitHistory';
  static const String bookingNow = '/bookingNow';
  static const String mainScreen = '/mainScreen';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case splash:
      //   return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return _fadeRoute(const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case mainScreen:
        return MaterialPageRoute(builder: (_) => const MainScreen());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return const Scaffold(body: Center(child: Text('Page not found')));
      },
    );
  }
}
