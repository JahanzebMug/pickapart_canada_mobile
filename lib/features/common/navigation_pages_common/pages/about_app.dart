import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      topColor: white,
      bottomColor: white,
      isSingleChildScrollView: true,
      child: Padding(
        padding: AppSpacing.paddingH20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 60,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: Text(
                      "About App",
                      style:
                          AppTextStyle.inter600W14Green.copyWith(fontSize: 16),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          AppImages.singleBackBtn,
                          height: 20,
                        )),
                  ),
                ],
              ),
            ),
            AppSpacing.height20,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSpacing.height20,
                Text(
                  "About US",
                  style: AppTextStyle.inter600W14Green
                      .copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                AppSpacing.height20,
                Text("Pick-a-part.ca is My Go-To Platform for Auto Parts",
                    style: AppTextStyle.inter600W14Green.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: appTheme,
                        height: 1.5)),
                AppSpacing.height20,
                Text(
                  "Pick-a-part.ca is where I go when I need affordable, high-quality used auto parts—fast. The platform makes it easy for me to search by make, model, or part type, with every listing verified and backed by trusted suppliers across Canada and North America. Whether I’m fixing up my daily ride or upgrading something under the hood, I know I can count on Pickapart.ca to make the process simple, reliable, and stress-free.I Get Real-Time Inventory and Convenient Pickups",
                  style: AppTextStyle.displayRegular2,
                ),
                AppSpacing.height20,
                Text("I Get Real-Time Inventory and Convenient Pickups",
                    style: AppTextStyle.inter600W14Green.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: appTheme,
                        height: 1.5)),
                AppSpacing.height20,
                Text(
                  "What makes Pick-a-part.ca stand out for me is the real-time inventory access. I can see exactly what's in stock across multiple salvage yards before I even step outside. Once I’ve found the part I need, I just reserve it online and pick it up when it works for me. Everything—from directions to pickup instructions—is clearly laid out, making the whole experience efficient and smooth from start to finish.",
                  style: AppTextStyle.displayRegular2,
                ),
                AppSpacing.height20,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
