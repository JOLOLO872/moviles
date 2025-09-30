import 'package:flutter/material.dart';
import 'star_icon.dart';

class RatingRow extends StatelessWidget {
  final int stars;        // número de estrellas llenas
  final String percentage; // porcentaje de votos
  final String count;      // número de rating (1-5)

  const RatingRow({
    required this.stars,
    required this.percentage,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    // Generar 5 íconos de estrella, llenos o vacíos
    List<Widget> starIcons = List.generate(
      5,
      (index) => StarIcon(filled: index < stars),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(width: 20, child: Text(count, style: TextStyle(color: Colors.white))),
          const SizedBox(width: 8),
          Row(children: starIcons),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: Color(0xFF663335),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                widthFactor: double.parse(percentage.replaceAll('%', '')) / 100,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFEA2833),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              percentage,
              textAlign: TextAlign.right,
              style: TextStyle(color: Color(0xFFC69193)),
            ),
          ),
        ],
      ),
    );
  }
}
