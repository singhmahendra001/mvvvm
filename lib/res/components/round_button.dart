import 'package:flutter/material.dart';

class RoundButton extends StatefulWidget {
  const RoundButton({super.key});

  @override
  State<RoundButton> createState() => _RoundButtonState();
}

class _RoundButtonState extends State<RoundButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 200,
      child: Text('Login'),
    );
  }
}