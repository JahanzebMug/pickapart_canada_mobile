// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';

class TextWithStaric extends StatelessWidget {
  final String firstText;
  final String secondText;
  TextStyle? textStyle;

  TextWithStaric(
      {Key? key,
      required this.firstText,
      required this.secondText,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          firstText,
          style: textStyle ?? AppTextStyle.montserratSemiBold14,
        ),
        const SizedBox(width: 2), // Spacing between texts
        Text(
          secondText,
          style: const TextStyle(
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}
