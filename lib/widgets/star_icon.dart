import 'package:flutter/material.dart';

class StarIcon extends StatelessWidget {
  final bool filled; // si la estrella está llena o vacía
  final double size;

  const StarIcon({required this.filled, this.size = 18});

  @override
  Widget build(BuildContext context) {
    return Icon(
      filled ? Icons.star : Icons.star_border,
      color: Color(0xFFEA2833),
      size: size,
    );
  }
}
