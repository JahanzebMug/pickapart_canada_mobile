import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/colors.dart';

BoxDecoration boxDecorationWithColor({
  Color? color,
}) {
  return BoxDecoration(
    color: color ?? Colors.white,
  );
}

BoxDecoration customContainerDecoration({
  Color color = white,
  double borderRadius = 0,
  double shadowBlurRadius = 0,
  double shadowSpreadRadius = 0,
  Color borderColor = backgroundLight,
  Color shadowColor = backgroundLight,
}) {
  return BoxDecoration(
    color: color,
    border: Border.all(color: borderColor),
    borderRadius: BorderRadius.circular(borderRadius),
    boxShadow: [
      BoxShadow(
        color: shadowColor,
        blurRadius: shadowBlurRadius,
        spreadRadius: shadowSpreadRadius,
        offset: const Offset(0, 0), // Shadow on all sides
      ),
    ],
  );
}

BoxDecoration boxDecorationWithColorAndRadius({
  Color? color,
  BorderRadius? radius,
}) {
  return BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: radius ?? BorderRadius.circular(6));
}

DottedBorder dottedBorderWithColorAndRadius({
  Widget? child,
  Color borderColor = appTheme,
  double dashPatternLength = 4.0,
  double dashPatternGap = 4.0,
  double strokeWidth = 1.0,
  BorderRadius radius = const BorderRadius.all(Radius.circular(6)),
  EdgeInsets padding = const EdgeInsets.all(8),
}) {
  return DottedBorder(
    borderType: BorderType.RRect,
    color: borderColor,
    dashPattern: [dashPatternLength, dashPatternGap],
    strokeWidth: strokeWidth,
    radius: radius.topLeft,
    padding: padding,
    child: ClipRRect(
      borderRadius: radius,
      child: child,
    ),
  );
}
