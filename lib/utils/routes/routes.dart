

import 'package:flutter/material.dart';
import 'package:mvvvmarch/utils/routes/routes_name.dart';
import 'package:mvvvmarch/view/home_screen.dart';
import 'package:mvvvmarch/view/login_screen.dart';

class Routes {
  static MaterialPageRoute<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
     case RoutesName.home:
    return  MaterialPageRoute(builder: (BuildContext context) => HomeScreen());
    case RoutesName.login:
    return  MaterialPageRoute(builder: (BuildContext context) => LoginScreen());
      default:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(
                  body: Column(
                    children: [
                      Center(
                        child: Text('No Routes Found'),
                      ),
                    ],
                  )
                ));
      
    }
  }
}