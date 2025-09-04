
import 'package:flutter/material.dart';
import 'package:mvvvmarch/res/components/round_button.dart';
import 'package:mvvvmarch/utils/routes/routes_name.dart';
import 'package:mvvvmarch/utils/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
          bool _obscureText = true; // by default password hidden

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   body: Center(
    //     child: InkWell(
    //       onTap: () {
    //         // Navigator.pushNamed(context, 'home_screen');
    //         // Navigator.pushNamed(context, RoutesName.home);
    //         // Utils.toastmessage("Internet not connected");
    //         // Utils.flushBarErrorMessage("Invalid User", context);
    //         Utils.snackBar('This msg from snackbar', context);

    //       },
    //       child: Text('Click'),
    //     ),
    //   ),
    // );

    // ------- Lecture 8 --------Tutorial

      double screenWidth = MediaQuery.of(context).size.width;
    

    return Scaffold(
       appBar: AppBar(
        title: const Text('Login Screen'),
        centerTitle: true,),
      body: SafeArea(
        
        child: Center(
          child: Container(
            width: screenWidth*0.7,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  
                  controller: emailController,
                  decoration: const InputDecoration(
                    hintText: 'Email',
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.alternate_email),
                  ),
                ),
               
                  TextFormField(
                  controller: passwordController,
                  obscureText: _obscureText,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(
                    hintText: 'Password',
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline),
                    // suffixIcon: Icon(Icons.visibility_off_outlined),
                    suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
              ), // icon bhi toggle hoga
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText; // toggle hide/show
                });
              },
            ),
                  ),
                ),
                SizedBox(height: 50,),
                RoundButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}