import 'package:flutter/material.dart';
import '../presentation/auth/signin_screen.dart';
import '../presentation/auth/signup_screen.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/splash_screen/splash_screen.dart';

class AppRoutes {
  static const String initialRoute = '/';
  static const String homeDashboard = '/home';
  static const String signIn = '/signIn';
  static const String signUp = '/signUp';

  static Map<String, WidgetBuilder> routes = {
    initialRoute: (context) => const SplashScreen(),
    homeDashboard: (context) => const HomeDashboard(),
    signIn: (context) => const SignInScreen(),
    signUp: (context) => const SignUpScreen(),
  };
}
