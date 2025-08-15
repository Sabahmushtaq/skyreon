import 'package:flutter/material.dart';
import 'package:skyreon/data/models/user_model.dart';
import 'package:skyreon/repository/user_repository.dart';
import 'package:skyreon/features/dashboard/home_screen.dart';
import 'package:skyreon/features/edit/edit_user_details_screen.dart';
import 'package:skyreon/features/login/login_screen.dart';
import 'package:skyreon/features/logout/logout_screen.dart';
import 'package:skyreon/features/signup/signup_screen.dart';
import 'package:skyreon/features/splash.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String details='/details';
  static const String logout='/logout';
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const AddUserScreen());
      case login:
        return MaterialPageRoute(builder: (_) =>  LoginView());
      case signup:
        return MaterialPageRoute(builder: (_) =>  SignUpView());
      case logout:
        return MaterialPageRoute(builder: (_) =>  LogoutScreen());
      case details:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null) {
          final AppUser user = args['user'];
          return MaterialPageRoute(
            builder: (_) => UserDetailsPage(
              user: user,
            
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('User not provided')),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('No route defined')),
          ),
        );
    }
  }
}