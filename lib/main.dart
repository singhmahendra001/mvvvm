import 'package:flutter/material.dart';
import 'package:mvvvmarch/pass.dart';
import 'package:mvvvmarch/utils/routes/routes.dart';
import 'package:mvvvmarch/utils/routes/routes_name.dart';
import 'package:mvvvmarch/view/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: LoginScreen()
      
      initialRoute: RoutesName.login,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}
