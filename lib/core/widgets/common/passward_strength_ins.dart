import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';

class PasswordStrengthText extends StatelessWidget {
  final String normalText1;
  final String boldText1;
  final String normalText2;
  final String boldText2;
  final String normalText3;
  final String boldText3;

  /// Optional styles
  final TextStyle? normalTextStyle;
  final TextStyle? boldTextStyle;

  const PasswordStrengthText({
    Key? key,
    required this.normalText1,
    required this.boldText1,
    required this.normalText2,
    required this.boldText2,
    required this.normalText3,
    required this.boldText3,
    this.normalTextStyle,
    this.boldTextStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultNormalStyle = AppTextStyle.bodySmall;
    final defaultBoldStyle = AppTextStyle.labelSmall;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: normalText1,
            style: normalTextStyle ?? defaultNormalStyle,
          ),
          TextSpan(
            text: boldText1,
            style: boldTextStyle ?? defaultBoldStyle,
          ),
          TextSpan(
            text: normalText2,
            style: normalTextStyle ?? defaultNormalStyle,
          ),
          TextSpan(
            text: boldText2,
            style: boldTextStyle ?? defaultBoldStyle,
          ),
          TextSpan(
            text: normalText3,
            style: normalTextStyle ?? defaultNormalStyle,
          ),
          TextSpan(
            text: boldText3,
            style: boldTextStyle ?? defaultBoldStyle,
          ),
        ],
      ),
    );
  }
}
