import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color borderColor;
  final double padding;
  final double borderRadius;
  final TextStyle? textStyle;

  final Color? iconColor;
  final Color? imageIconColor;
  final double? width;
  final String? imageIcon;
  final double? height;
  final bool isLoading;
  final double? iconSize;
  final MainAxisAlignment mainAxisAlignment;

  const CustomButton(
      {super.key,
      required this.text,
      this.icon,
      required this.onPressed,
      this.backgroundColor = primaryColor,
      this.borderColor = primaryColor,
      this.padding = 16.0,
      this.borderRadius = 4.0,
      this.textStyle,
      this.iconColor,
      this.imageIconColor,
      this.isLoading = false,
      this.height = 40.0, // Default height is 40
      this.width,
      this.imageIcon,
      this.mainAxisAlignment = MainAxisAlignment.center,
      this.iconSize});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width, // Use custom width if provided
      height: height,
      child: Material(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor, width: 1),
        ),
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: _getSplashColor(),
          child: IntrinsicWidth(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: (height ?? 40) / 4, // Adjust vertical padding
                horizontal: padding / 1, // Adjust horizontal padding
              ),
              child: isLoading
                  ? Center(
                      child: SizedBox(
                        width: (height ?? 40) / 2.1,
                        height: (height ?? 40) / 2.1,
                        child: const CircularProgressIndicator(
                          color: white,
                          strokeWidth: 2,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: mainAxisAlignment,
                      children: [
                        if (imageIcon != null) ...[
                          Image.asset(
                            imageIcon!,
                            color: imageIconColor ?? _defaultTextColor(),
                            height: 20,
                          ),
                        ],
                        if (imageIcon != null)
                          AppSpacing.width10
                        else
                          AppSpacing.width2,
                        Text(
                          text,
                          style: textStyle ??
                              AppTextStyle.montserratSemiBoldDark14,
                        ),
                        if (icon != null) ...[
                          AppSpacing.width10,
                          Icon(
                            icon,
                            color: iconColor ?? _defaultTextColor(),
                            size: iconSize ?? 20,
                          )
                        ],
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Color _defaultTextColor() {
    return (textStyle ?? AppTextStyle.montserratSemiBoldDark14).color ??
        Colors.black;
  }

  Color _getSplashColor() {
    return backgroundColor == appTheme || backgroundColor == primaryColor
        ? white.withOpacity(0.3)
        : primaryColor.withOpacity(0.3);
  }
}
