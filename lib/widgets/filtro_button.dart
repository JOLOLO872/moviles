import 'package:flutter/material.dart';

class FiltroButton extends StatelessWidget {
  final String titulo;
  final VoidCallback onTap;
  const FiltroButton({super.key, required this.titulo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF472326),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          titulo,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'Plus Jakarta Sans',
          ),
        ),
      ),
    );
  }
}