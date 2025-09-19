import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';

Widget buildLoading() {
  return BaseLayout(
    isSingleChildScrollView: true,
    child: Padding(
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
              // Back button shimmer
              Align(
                alignment: Alignment.topLeft,
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    height: 40,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              AppSpacing.height10,

              // Banner shimmer
              _buildShimmerBanner(),

              AppSpacing.height20,

              // Create Business Account Button
              Align(
                alignment: Alignment.bottomRight,
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    height: 40,
                    width: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: Colors.grey.shade300),
              ),

              // Title shimmer
              Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: 14,
                  width: 120,
                  color: Colors.white,
                ),
              ),

              Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: Colors.grey.shade300),
              ),

              // Dynamic: show 5 shimmer profile cards
              ...List.generate(5, (_) => _buildShimmerProfileCard()),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildShimmerProfileCard() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: AppSpacing.paddingH10V10,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Container(
                height: 20,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            AppSpacing.height10,
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                AppSpacing.width20,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: 100, color: Colors.white),
                      AppSpacing.height10,
                      Container(height: 10, width: 200, color: Colors.white),
                      AppSpacing.height10,
                      Container(height: 10, width: 150, color: Colors.white),
                      AppSpacing.height10,
                      Container(
                        height: 30,
                        width: 130,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildShimmerBanner() {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      width: double.infinity,
      padding: AppSpacing.paddingH20V20,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.insert_invitation_outlined, color: Colors.grey),
          AppSpacing.width20,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 150, color: Colors.white),
                AppSpacing.height10,
                Container(
                    height: 10, width: double.infinity, color: Colors.white),
                AppSpacing.height10,
                Container(height: 10, width: 200, color: Colors.white),
              ],
            ),
          )
        ],
      ),
    ),
  );
}
