// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';

class ItemContainer extends StatelessWidget {
  String t1;
  String t2;
  String t3;
  ItemContainer(
      {super.key, required this.t1, required this.t2, required this.t3});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
          borderRadius: 12, color: lightGreen, borderColor: lightGreen),
      child: Padding(
        padding: AppSpacing.paddingV8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              t1,
              style: AppTextStyle.bodyLargeBlack500,
            ),
            AppSpacing.height10,
            Text(
              t2,
              style: AppTextStyle.bodyLargeBlack700,
            ),
          ],
        ),
      ),
    );
  }
}
