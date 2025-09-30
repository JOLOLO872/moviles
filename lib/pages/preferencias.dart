import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';
import '../widgets/genero_button.dart';

class Preferencias extends StatefulWidget {
  const Preferencias({super.key});

  @override
  State<Preferencias> createState() => _PreferenciasState();
}

class _PreferenciasState extends State<Preferencias> {
  final List<String> generos = const [
    'Acción',
    'Comedia',
    'Drama',
    'Sci-Fi',
    'Suspenso',
    'Romance',
    'Animación',
    'Documentales',
    'Horrores',
    'Fantasía',
  ];

  final Set<String> seleccionados = {};

  void toggleGenero(String genero) {
    setState(() {
      if (seleccionados.contains(genero)) {
        // Evitar que se quiten si quedan menos de 3
        if (seleccionados.length > 3) {
          seleccionados.remove(genero);
        }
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
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Título principal
            Text(
              'Tus Preferencias',
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 8),

            Text(
              'Selecciona al menos 3 géneros para disfrutar!',
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Géneros',
                style: AppTextStyles.title.copyWith(fontSize: 18),
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: generos
                  .map((genero) => GeneroButton(
                        nombre: genero,
                        seleccionado: seleccionados.contains(genero),
                        onTap: () => toggleGenero(genero),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 30),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Películas favoritas',
                style: AppTextStyles.title.copyWith(fontSize: 18),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              style: AppTextStyles.body.copyWith(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF472326),
                hintText: 'Buscar Películas',
                hintStyle: AppTextStyles.body.copyWith(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 8),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Agrega las películas que más te gusten',
                style: AppTextStyles.body.copyWith(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Botón Hecho (activo solo si hay 3 géneros seleccionados)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: seleccionados.length >= 3
                    ? () {
                        // TODO: acción de continuar
                        print("Seleccionados: $seleccionados");
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryRed,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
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
