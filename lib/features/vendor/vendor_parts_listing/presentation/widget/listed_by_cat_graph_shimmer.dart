import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';

class TotalListedCategoryMobileShimmer extends StatelessWidget {
  const TotalListedCategoryMobileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
        color: white, // White container remains visible
        borderRadius: 6,
        borderColor: white,
      ),
      child: Padding(
        padding: AppSpacing.paddingH10V10,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Static heading
            Text(
              "Total Listed By Category",
              style: AppTextStyle.bodyLargeBlack500,
            ),
            const SizedBox(height: 10),

            // ✅ Shimmer for chart area
            Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Column(
                children: [
                  Container(
                    height: 180,
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ✅ Simulated shimmered legend
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 8,
                    children: List.generate(3, (index) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 100,
                            height: 10,
                            color: Colors.grey.shade300,
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
