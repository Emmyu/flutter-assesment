import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    this.text,
    this.size,
    this.color,
    this.fontWeight,
  });

  final String? text;
  final double? size;
  final Color? color;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? "Medical Center",
      style: TextStyle(
        color: color ?? Colors.white,
        fontSize: size ?? 24,
        fontWeight: fontWeight ?? FontWeight.bold,
      ),
    );
  }
}
