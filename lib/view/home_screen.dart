
import 'package:flutter/material.dart';
 class HomeScreen extends StatefulWidget {
   const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   @override
   Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: Colors.purple,
       appBar: AppBar(
         title: const Text("MVVVM Architecture"),
       ),
       body: const Center(
         child: Text("Home Screen"),
       ),
     );
   }
}