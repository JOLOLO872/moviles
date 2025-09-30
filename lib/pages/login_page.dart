import 'package:flutter/material.dart';
import '../widgets/login_text_field.dart';
import '../widgets/login_button.dart';
import '../widgets/forgot_password_text.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Callback que se llama al iniciar sesión correctamente
  final VoidCallback onLoginSuccess;

  LoginPage({super.key, required this.onLoginSuccess});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: size.height - 32),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cabecera con flecha
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Alétheia',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.05),

                  Text(
                    'Bienvenido',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: size.height * 0.05),

                  // Campos de texto
                  LoginTextField(label: 'Email', controller: emailController),
                  SizedBox(height: 20),
                  LoginTextField(
                      label: 'Password',
                      isPassword: true,
                      controller: passwordController),
                  SizedBox(height: 8),

                  ForgotPasswordText(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                                Text('Función de recuperación de contraseña')),
                      );
                    },
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: LoginButton(
                          text: 'Iniciar sesión',
                          onPressed: () {
                            String email = emailController.text;
                            String password = passwordController.text;

                            // Aquí validarías el login real
                            if (email.isNotEmpty && password.isNotEmpty) {
                              onLoginSuccess(); // Notifica login exitoso
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Por favor ingresa email y password')),
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: LoginButton(
                          text: 'Registrarse',
                          isFilled: false,
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: SizedBox()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
