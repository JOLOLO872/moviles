import 'package:flutter/material.dart';
import 'package:alethia/pages/login_page.dart';
import 'package:alethia/pages/main_navigation.dart';

void main() {
  runApp(FlutterApp());
}

class FlutterApp extends StatelessWidget {
  // Notificadores de tema y ancho
  final ValueNotifier<bool> darkNotifier = ValueNotifier(true);
  final ValueNotifier<double> widthFactorNotifier = ValueNotifier(1.0);

  // Simulación de login (aquí podrías usar un estado real)
  final ValueNotifier<bool> isLoggedIn = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isLoggedIn,
      builder: (context, logged, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: logged
              ? MainNavigation(
                  darkNotifier: darkNotifier,
                  widthFactorNotifier: widthFactorNotifier,
                )
              : LoginPage(
                  onLoginSuccess: () {
                    // Cuando el login sea exitoso
                    isLoggedIn.value = true;
                  },
                ),
        );
      },
    );
  }
}
