import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.maxLine,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textDecoration,
    this.textOverflow,
    this.textAlign,
    this.textDirection,
  });
  final String text;
  final int? maxLine;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextDecoration? textDecoration;
  final TextOverflow? textOverflow;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLine,
      textAlign: textAlign,
      textDirection: textDirection,
      style: TextStyle(
        decoration: textDecoration,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        overflow: textOverflow,
      ),
    );
  }
}
