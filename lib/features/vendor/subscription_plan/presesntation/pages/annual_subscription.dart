import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/subscription_plan/presesntation/pages/plane_table.dart';

class AnnualSubscriptionPage extends StatefulWidget {
  const AnnualSubscriptionPage({super.key});

  @override
  State<AnnualSubscriptionPage> createState() => _AnnualSubscriptionPageState();
}

class _AnnualSubscriptionPageState extends State<AnnualSubscriptionPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSpacing.height20,
          Center(
            child: Text(
              "Select a plan that fits you.",
              style: AppTextStyle.montserratSemi600Black25,
            ),
          ),
          AppSpacing.height20,

          /// Plans Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = 0;
                      });
                    },
                    child: _SubscriptionCard(
                      iconPath: AppImages.startupplane,
                      title: "Free",
                      price: "Free",
                      buttonText: "Fcd ..ree",
                      tagline:
                          "ideal for small vendors or those starting on the plateform",
                      onPressed: () {},
                      features: [
                        FeatureItem(text: "2 months free trial"),
                        FeatureItem(text: "10 Listings"),
                        FeatureItem(text: "Inventory Management"),
                        FeatureItem(text: "Access to Dashboard"),
                      ],
                      isSelected: selectedIndex == 0,
                    ),
                  ),
                ),
                AppSpacing.width10,
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = 1;
                      });
                    },
                    child: _SubscriptionCard(
                      iconPath: AppImages.premiumPlan,
                      title: "Premium",
                      price: "\$6000",
                      buttonText: "Try Premium Now",
                      tagline:
                          "Perfect for vendors with larger inventorise seeking more tools to grow",
                      onPressed: () {},
                      features: [
                        FeatureItem(text: "2 months free trial"),
                        FeatureItem(text: "50 Listings"),
                        FeatureItem(text: "Inventory Management"),
                        FeatureItem(text: "Access to Dashboard"),
                        FeatureItem(text: "Realtime Notifications"),
                      ],
                      isSelected: selectedIndex == 1,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: AppSpacing.paddingV20,
            child: Divider(
              color: backgroundLight,
            ),
          ),

          Text(
            "Compare All Features",
            style: AppTextStyle.montserratSemi600Black25,
          ),

          AppSpacing.height20,

          const SizedBox(
            child: ChoosePlaneTable(),
          ),
        ],
      ),
    );
  }
}

/// ✅ Model for feature list item
class FeatureItem {
  final String text;
  final bool isAvailable;

  FeatureItem({required this.text, this.isAvailable = true});
}

/// ✅ Reusable subscription card widget
class _SubscriptionCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String price;
  final String buttonText;
  final String tagline;
  final List<FeatureItem> features;
  final VoidCallback onPressed;
  final bool isSelected;

  const _SubscriptionCard({
    required this.iconPath,
    required this.title,
    required this.price,
    required this.buttonText,
    required this.tagline,
    required this.features,
    required this.onPressed,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: customContainerDecoration(
        borderColor: isSelected ? primaryColor : blackTextColor,
        borderRadius: 6,
        color: white,
      ),
      child: Padding(
        padding: AppSpacing.paddingH10V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Icon + Title
            Row(
              children: [
                Image.asset(iconPath, height: 30, width: 30),
                AppSpacing.width20,
                Text(
                  title,
                  style: AppTextStyle.bodyLargeBlack700.copyWith(fontSize: 14),
                ),
              ],
            ),
            AppSpacing.height10,

            /// Price
            Row(
              children: [
                Text(price, style: AppTextStyle.bodyLargeBlack700),
                Text("/month", style: AppTextStyle.bodyLargeBlack50014),
              ],
            ),
            AppSpacing.height10,

            /// Button
            CustomButton(
              width: double.infinity,
              text: buttonText,
              onPressed: onPressed,
              textStyle: AppTextStyle.displayMedium10White,
              backgroundColor: isSelected ? primaryColor : appTheme,
              iconColor: white,
              borderColor: Colors.transparent,
            ),
            AppSpacing.height10,

            /// Tagline
            Text(tagline,
                style: AppTextStyle.bodyLargeBlack50014.copyWith(fontSize: 12)),
            AppSpacing.height10,

            /// Features
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: features
                  .map(
                    (feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          feature.isAvailable
                              ? Image.asset(AppImages.tickBlue,
                                  height: 15, width: 15)
                              : const Icon(Icons.cancel,
                                  size: 16, color: Colors.red),
                          AppSpacing.width10,
                          Expanded(
                            child: Text(
                              feature.text,
                              style: AppTextStyle.bodyLargeBlack50010W400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
