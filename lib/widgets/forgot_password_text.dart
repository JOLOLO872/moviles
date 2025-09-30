import 'package:flutter/material.dart';

class ForgotPasswordText extends StatelessWidget {
  final VoidCallback onPressed;

  const ForgotPasswordText({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          '¿Olvidó la contraseña?',
          style: TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
