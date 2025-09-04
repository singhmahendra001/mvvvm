import 'package:flutter/material.dart';

class PasswordToggleExample extends StatefulWidget {
  @override
  _PasswordToggleExampleState createState() => _PasswordToggleExampleState();
}

class _PasswordToggleExampleState extends State<PasswordToggleExample> {
  bool _obscureText = true; // password shuru me hidden
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Password Show/Hide Example")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: TextFormField(
          controller: passwordController,
          obscureText: _obscureText,       // hide/show control
          obscuringCharacter: '*',         // hidden mode me * dikhayega
          decoration: InputDecoration(
            hintText: 'Password',
            labelText: 'Password',
            prefixIcon: Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText; // toggle hide/show
                });
              },
            ),
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}
