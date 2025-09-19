import 'package:flutter/material.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/colors.dart';

class OverviewPartsTableMobileShimmer extends StatelessWidget {
  const OverviewPartsTableMobileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: AppSpacing.paddingAll20,
                child: Text(
                  "Listed Parts",
                  style: AppTextStyle.bodyLargeBlack500,
                ),
              ),
              Padding(
                padding: AppSpacing.paddingH4V4,
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildShimmerTableHeader(),
                        _buildShimmerTableBody(),
                        _buildShimmerTableBody(),
                        _buildShimmerTableBody(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerTableHeader() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: appTheme, width: 1.5),
          bottom: BorderSide(color: appTheme, width: 1.5),
        ),
        color: lightBlue,
      ),
      child: Row(
        children: List.generate(10, (index) {
          return Container(
            width: _getColumnWidth(index),
            height: 40,
            margin: const EdgeInsets.only(right: 4),
            color: Colors.grey.shade300,
          );
        }),
      ),
    );
  }

  Widget _buildShimmerTableBody() {
    return Column(
      children: List.generate(3, (rowIndex) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: List.generate(10, (colIndex) {
              return Container(
                width: _getColumnWidth(colIndex),
                height: 40,
                margin: const EdgeInsets.only(right: 4),
                color: Colors.grey.shade300,
              );
            }),
          ),
        );
      }),
    );
  }

  double _getColumnWidth(int index) {
    switch (index) {
      case 0:
      case 1:
      case 4:
      case 5:
        return 100;
      case 2:
        return 170;
      case 3:
      case 6:
      case 7:
      case 8:
      case 9:
        return 150;
      default:
        return 100;
    }
  }
}
