import 'package:flutter/material.dart';
import '../widgets/rating_row.dart';
import '../widgets/custom_button.dart';

class PeliculaXPage extends StatelessWidget {
  const PeliculaXPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Imagen principal
          Container(
            width: double.infinity,
            height: 320,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage("https://picsum.photos/390/320"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Título y duración
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("The Midnight Bloom",
                    style: TextStyle(color: Colors.white, fontSize: 22)),
                const SizedBox(height: 4),
                Text("2023 · 2h 15m",
                    style: TextStyle(color: Color(0xFFC69193), fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Ratings
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                RatingRow(stars: 5, percentage: "40%", count: "5"),
                RatingRow(stars: 4, percentage: "30%", count: "4"),
                RatingRow(stars: 3, percentage: "15%", count: "3"),
                RatingRow(stars: 2, percentage: "10%", count: "2"),
                RatingRow(stars: 1, percentage: "5%", count: "1"),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Descripción
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "En una ciudad donde los sueños son tan fugaces como la floración de medianoche, "
              "una joven artista llamada Anya descubre un mundo oculto bajo la superficie de la ciudad, "
              "donde la creatividad y la magia se entrelazan.",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),

          // Imagen secundaria
          Container(
            width: 358,
            height: 201,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage("https://picsum.photos/358/201"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Botón favoritos
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomButton(text: "Agregar a Favoritos"),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
