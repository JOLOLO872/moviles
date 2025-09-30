import 'package:flutter/material.dart';
import '../widgets/comenzar_button.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Container(
        width: screenWidth,
        color: AppColors.backgroundDark,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: screenWidth,
              height: screenHeight * 0.4,
              child: Image.asset("assets/images/banner.png"), // tu imagen
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Descubre Películas Hechas Para Tí',
                textAlign: TextAlign.center,
                style: AppTextStyles.title,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                'Obtén recomendaciones personalizadas basadas en tus gustos y preferencias cinematográficos',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
            ),
            const SizedBox(height: 30),
            ComenzarButton(
              onPressed: () {
                // Acción si quieres
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
