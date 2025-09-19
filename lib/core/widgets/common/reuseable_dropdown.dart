// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T selectedValue;
  final String label;
  final Function(T?)? onChanged;
  Color borderColor;
  bool hasLabel;
  double? height;
  double? width;
  TextStyle? textStyle;
  TextStyle? labelStyle;
  Color iconColor;
  CustomDropdown(
      {super.key,
      required this.items,
      required this.selectedValue,
      required this.label,
      this.borderColor = appTheme,
      this.onChanged,
      this.width,
      this.textStyle,
      this.labelStyle,
      this.hasLabel = true,
      this.iconColor = primaryColor,
      this.height = 40});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasLabel == true) ...[
          Text(
            label,
            style: labelStyle ?? AppTextStyle.montserratSemiBold14,
          ),
          AppSpacing.height10,
        ] else ...[
          const SizedBox(),
        ],
        Container(
          height: height,
          width: width,
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(
              color: borderColor,
              width: 1.0,
            ),
          ),
          child: DropdownButton<T>(
            dropdownColor: white,
            value: selectedValue,
            isExpanded: true,
            onChanged: onChanged,
            underline: const SizedBox(),
            icon: Image.asset(
              AppImages.downArrow,
              height: 16,
              color: iconColor,
            ),
            items: items.map<DropdownMenuItem<T>>((T value) {
              return DropdownMenuItem<T>(
                value: value,
                child: Text(
                  value.toString(),
                  style: AppTextStyle.montserratRegular12,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
