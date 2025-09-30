import 'package:flutter/material.dart';
import '../widgets/genero_button.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';

class Preferencias extends StatefulWidget {
  const Preferencias({super.key});

  @override
  State<Preferencias> createState() => _PreferenciasState();
}

class _PreferenciasState extends State<Preferencias> {
  final List<String> generos = const [
    'Acción', 'Comedia', 'Drama', 'Sci-Fi', 'Suspenso',
    'Romance', 'Animación', 'Documentales', 'Horrores', 'Fantasía',
  ];

  final Set<String> seleccionados = {};

  void toggleGenero(String genero) {
    setState(() {
      if (seleccionados.contains(genero)) {
        if (seleccionados.length > 3) seleccionados.remove(genero);
      } else {
        seleccionados.add(genero);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Container(
        width: screenWidth,
        color: AppColors.backgroundDark,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Tus Preferencias', style: AppTextStyles.title.copyWith(fontSize: 22)),
            const SizedBox(height: 8),
            Text('Selecciona al menos 3 géneros para disfrutar!',
                style: AppTextStyles.body.copyWith(fontSize: 16)),
            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text('Géneros', style: AppTextStyles.title.copyWith(fontSize: 18)),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: generos.map((g) => GeneroButton(
                nombre: g,
                seleccionado: seleccionados.contains(g),
                onTap: () => toggleGenero(g),
              )).toList(),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: seleccionados.length >= 3
                    ? () => print("Seleccionados: $seleccionados")
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryRed,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Hecho', style: AppTextStyles.button),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
