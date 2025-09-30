import 'package:flutter/material.dart';
import 'package:alethia/theme/colors.dart';
import 'package:alethia/theme/text_styles.dart';

class GeneroButton extends StatelessWidget {
final String nombre;
final bool seleccionado;
final VoidCallback onTap;

  const GeneroButton({
    super.key,
    required this.nombre,
    required this.seleccionado,
    required this.onTap,
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical:12 ),
        decoration: BoxDecoration(
          color: seleccionado ? AppColors.primaryRed : const Color(0XFF472326),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          nombre,
          style: AppTextStyles.body.copyWith(
            fontSize: 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}