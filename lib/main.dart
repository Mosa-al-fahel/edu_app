import 'package:edu_app/core/di/dependency_injection.dart';
import 'package:edu_app/core/router/router.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  runApp(MyApp(router: AppRouter()));
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});
  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter',
      initialRoute: AppRouts.homePage,
      onGenerateRoute: router.getRouts,
    );
  }
}
