import 'package:edu_app/core/router/router.dart';
import 'package:edu_app/core/router/routs.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp(router:AppRouter()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key , required this.router});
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


 
