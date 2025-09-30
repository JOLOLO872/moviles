import 'package:alethia/widgets/comenzar_button.dart';
import 'package:flutter/material.dart';
import 'package:alethia/theme/colors.dart';
import 'package:alethia/theme/text_styles.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth= MediaQuery.of(context).size.width;
    final double screenHeight= MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: Container(
        width: screenWidth,
        color: AppColors.backgroundDark,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //aqui va la imagen principal 
            SizedBox(
              width: screenWidth,
              height: screenHeight * 0.4,
              child: Image.asset(""),
            ),
            const SizedBox(height: 20),
            //titulo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:16.0 ),
              child: Text(
                  'Descubre Películas Hechas Para Tí',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title,
                ), 
              ),
              const SizedBox(height: 10),

              //Descripcion

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  'Obtén recomendaciones personalizadas basadas en tus gustos y preferencias cinematográficos',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body,
                ),
              ),
              const SizedBox(height: 30),
              //boton "Comenzar"
              ComenzarButton(
                onPressed: (){
                  //Todo: para navegar a otra pantalla
                },
              ),
              const SizedBox(height: 30),

              //boton "Comenzar"

              ComenzarButton(
                onPressed: () {
                  //Todo:navegar a otra pantlalla
                },
              ),
          ],
        ),
      ),
    );
  }
}

