import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/homepage.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Route getRouts(RouteSettings setting) {
    switch (setting.name) {
      case AppRouts.homePage:
        return MaterialPageRoute(builder: ((context) => MyHomePage(title: "")));
      default:
        return MaterialPageRoute(
          builder: (context) => Center(child: Text('data')),
        );
    }
  }
}
