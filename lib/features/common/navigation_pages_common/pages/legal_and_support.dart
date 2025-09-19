// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalAndSupport extends StatelessWidget {
  const LegalAndSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      topColor: white,
      bottomColor: white,
      child: Column(
        children: [
          Container(
            height: 60,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Center(
                  child: Text(
                    "Legal & Support",
                    style: AppTextStyle.inter600W14Green.copyWith(fontSize: 16),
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
                        width: 20,
                      )),
                ),
              ],
            ),
          ),
          AppSpacing.height20,
          Padding(
            padding: AppSpacing.paddingH20,
            child: Column(
              children: [
                Container(
                  decoration: customContainerDecoration(
                      borderColor: borders, borderRadius: 6),
                  child: ListTile(
                    onTap: () {
                      context.pushNamed(Routes.helpCenter.name);
                    },
                    leading: Image.asset(
                      AppImages.helpcenter,
                      height: 25,
                      width: 25,
                    ),
                    title: Text(
                      "Help Center",
                      style: AppTextStyle.bodySmall,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: darkTextBody, size: 20),
                  ),
                ),
                AppSpacing.height20,
                Container(
                  decoration: customContainerDecoration(
                      borderColor: borders, borderRadius: 6),
                  child: ListTile(
                    onTap: () async {
                      final Uri url = Uri.parse(PRIVACYPOLICYURL);
                      try {
                        await launchUrl(url,
                            mode: LaunchMode.externalApplication);
                      } catch (e) {
                        showMessageDialog(
                          context,
                          "Could not open the website.",
                          isWarning: true,
                        );
                      }
                    },
                    leading: Image.asset(
                      AppImages.privacyPolicy,
                      height: 25,
                      width: 25,
                    ),
                    title: Text(
                      "Privacy Policy",
                      style: AppTextStyle.bodySmall,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: darkTextBody, size: 20),
                  ),
                ),
                AppSpacing.height20,
                Container(
                  decoration: customContainerDecoration(
                      borderColor: borders, borderRadius: 6),
                  child: ListTile(
                    onTap: () async {
                      final Uri url = Uri.parse(TERMSANDCONDITIONSURL);
                      try {
                        await launchUrl(url,
                            mode: LaunchMode.externalApplication);
                      } catch (e) {
                        showMessageDialog(
                          context,
                          "Could not open the website.",
                          isWarning: true,
                        );
                      }
                    },
                    leading: Image.asset(
                      AppImages.termsConditions,
                      height: 25,
                      width: 25,
                    ),
                    title: Text(
                      "Terms and conditions",
                      style: AppTextStyle.bodySmall,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: darkTextBody, size: 20),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
