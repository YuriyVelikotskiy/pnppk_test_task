import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final color;
  final textColor;
  final String buttonText;
  final double buttonRadiusRounding = 40;
  final VoidCallback? onPressed;

  const Button({
    super.key,
    this.color,
    this.textColor,
    required this.buttonText,
    this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(buttonRadiusRounding),
          child: Container(
            color: color,
            child: Center(
              child: Text(
                buttonText,
                style: TextStyle(color: textColor, fontSize: 22),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
