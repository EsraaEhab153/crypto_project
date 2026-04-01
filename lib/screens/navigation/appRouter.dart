import 'package:crypto_project/screens/auth/auth_screen.dart';
import 'package:crypto_project/screens/home/home_screen.dart';
import 'package:crypto_project/screens/navigation/routes.dart';
import 'package:crypto_project/screens/onboarding/firstOnBoarding.dart';
import 'package:crypto_project/screens/onboarding/thirdOnBoarding.dart';
import 'package:crypto_project/screens/profile_screen.dart';
import 'package:crypto_project/screens/settings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../auth/register_screen.dart';
import '../onboarding/secondOnBoarding.dart';

class AppRouter {
  static Route generateRouts(RouteSettings settings) {
    switch (settings.name) {
      case Routes.firstOnBoarding:
        return MaterialPageRoute(
            builder: (_) => FirstOnBoarding(),
        settings: settings);
      case Routes.secondOnBoarding:
        return MaterialPageRoute(builder: (_) => SecondOnBoarding(),
            settings: settings);
      case Routes.thirdOnBoarding:
        return MaterialPageRoute(builder: (_) => ThirdOnBoarding());
      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case Routes.settingsScreen:
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.registerScreen:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case Routes.authScreen:
        return MaterialPageRoute(builder: (_) => AuthScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text("Something went wrong"))),
        );
    }
  }
}
