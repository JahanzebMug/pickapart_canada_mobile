import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class TyresSelectionButton extends StatelessWidget {
  final bool hasValue;
  final String fallbackText;
  final VoidCallback onPressed;
  final String? title;
  final String? subtitle;

  const TyresSelectionButton({
    super.key,
    required this.hasValue,
    required this.fallbackText,
    required this.onPressed,
    this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    if (hasValue) {
      return SizedBox(
        width: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.white.withOpacity(0.1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          ),
          onPressed: onPressed,
          child: Column(
            children: [
              if (title != null) Text(title!, style: AppTextStyle.bodyLargeBlack50014),
              if (subtitle != null) AppSpacing.height10,
              if (subtitle != null) Text(subtitle!, style: AppTextStyle.bodyLargeBlack50014),
            ],
          ),
        ),
      );
    } else {
      return CustomButton(
        width: double.infinity,
        text: fallbackText,
        borderColor: lightGreen,
        backgroundColor: lightGreen,
        borderRadius: 6,
        textStyle: AppTextStyle.labelMediumGrey14,
        onPressed: onPressed,
      );
    }
  }
}
