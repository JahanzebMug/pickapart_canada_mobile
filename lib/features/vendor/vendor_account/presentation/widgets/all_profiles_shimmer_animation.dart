import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/constant/app_spacing.dart';

class VendorProfileShimmer extends StatelessWidget {
  const VendorProfileShimmer({super.key});

  Widget _shimmerBox({double height = 16, double width = double.infinity}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.paddingH10V20,
      child: Container(
        width: double.infinity,
        decoration: customContainerDecoration(
          borderColor: primaryColor,
          borderRadius: 6,
        ),
        child: Padding(
          padding: AppSpacing.paddingH20V20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: _shimmerBox(height: 35, width: 100),
              ),
              AppSpacing.height20,
              _shimmerBox(height: 16, width: 160),
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: appTheme),
              ),
              ...List.generate(3, (_) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _shimmerBox(height: 30, width: 30),
                              AppSpacing.width20,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _shimmerBox(height: 14, width: 120),
                                    AppSpacing.height10,
                                    _shimmerBox(height: 12, width: 180),
                                    AppSpacing.height10,
                                    _shimmerBox(height: 12, width: 160),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height20,
                          Align(
                            alignment: Alignment.bottomRight,
                            child: _shimmerBox(height: 30, width: 100),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
