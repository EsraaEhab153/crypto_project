import 'package:crypto_project/screens/navigation/appRouter.dart';
import 'package:crypto_project/screens/navigation/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Crypto",
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.firstOnBoarding,
      onGenerateRoute: AppRouter.generateRouts,
    );
  }
}
