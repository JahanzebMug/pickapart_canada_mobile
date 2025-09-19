// ignore_for_file: must_be_immutable, avoid_print

import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:picksapart/core/constant/app_labels_web.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

/// A widget that displays a dotted border with file upload functionality.
class DottedBorderFileUploaderMobile extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final VoidCallback? onButtonPressed;
  final String? buttonText;
  final Color? buttonColor;
  final Color? buttonBorderColor;
  final Color borderColor;
  final double dashPatternLength;
  final double dashPatternGap;
  final double strokeWidth;
  final BorderRadius radius;
  final TextStyle? buttonTextStyle;
  final String? icon;
  final TextStyle? titleTextStyle;
  final TextStyle? subtitleTextStyle;
  final VoidCallback? onChangedFileButtonPressed;
  final bool isFileUploaded;
  final VoidCallback? onPickDateOnpressed;
  String pickedExpiryDate;
  final bool showDate;

  DottedBorderFileUploaderMobile(
      {Key? key,
      this.title,
      this.subtitle,
      this.onButtonPressed,
      this.buttonText,
      this.buttonColor,
      this.buttonBorderColor,
      this.borderColor = Colors.grey,
      this.dashPatternLength = 4.0,
      this.dashPatternGap = 4.0,
      this.strokeWidth = 1.0,
      this.buttonTextStyle,
      this.icon,
      this.titleTextStyle,
      this.subtitleTextStyle,
      this.isFileUploaded = false,
      this.onPickDateOnpressed,
      this.radius = const BorderRadius.all(Radius.circular(6)),
      this.onChangedFileButtonPressed,
      this.pickedExpiryDate = '',
      this.showDate = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      borderType: BorderType.RRect,
      color: borderColor,
      dashPattern: [dashPatternLength, dashPatternGap],
      strokeWidth: strokeWidth,
      radius: radius.topLeft,
      child: ClipRRect(
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (icon != null && icon!.isNotEmpty)
                  Image.asset(
                    icon!,
                    height: 40,
                  ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: titleTextStyle ??
                              AppTextStyle.montserratSemiBold13Reg,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: subtitleTextStyle ??
                              AppTextStyle.montserratSemiBold13Reg.copyWith(
                                color: appTheme.withOpacity(0.5),
                                fontSize: 12,
                              ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      AppSpacing.height10,

                      const SizedBox(width: 20),
                      Row(
                        children: [
                          _buildButton(),
                          AppSpacing.width20,
                          if (isFileUploaded &&
                              onChangedFileButtonPressed != null)
                            CustomButton(
                              text: AppLabelsWeb.changeFile,
                              onPressed: onChangedFileButtonPressed!,
                              backgroundColor: white,
                              borderColor: appTheme,
                              textStyle: AppTextStyle.bodySmall,
                            ),
                        ],
                      ),
                      // _buildButton(),
                      if (isFileUploaded && showDate == true)
                        Column(
                          children: [
                            const Divider(
                              color: appTheme,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLabelsWeb.enterExpiryDate,
                                  style: AppTextStyle.titleSmall,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      pickedExpiryDate == ""
                                          ? "dd/mm/yyy"
                                          : pickedExpiryDate,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall!
                                          .copyWith(color: appTheme),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        onPickDateOnpressed!();
                                      },
                                      icon: const Icon(
                                        Icons.date_range,
                                        color: appTheme,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        )
                      else
                        const SizedBox(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    if (onButtonPressed != null && buttonText != null) {
      return CustomButton(
        text: buttonText!,
        onPressed: onButtonPressed!,
        backgroundColor: buttonColor ?? appTheme,
        borderColor: buttonBorderColor ?? borderColor,
        textStyle: buttonTextStyle,
      );
    }
    return const SizedBox();
  }
}
