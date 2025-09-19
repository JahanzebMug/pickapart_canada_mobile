// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/mobile/dotted_divider.dart';
import 'package:url_launcher/url_launcher.dart';

class FullScreenDrawer extends StatefulWidget {
  final Function refreshUI;
  const FullScreenDrawer({super.key, required this.refreshUI});

  @override
  State<FullScreenDrawer> createState() => _FullScreenDrawerState();
}

class _FullScreenDrawerState extends State<FullScreenDrawer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mintGreen,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Card(
                color: mintGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                child: IconButton(
                  icon: Image.asset(
                    AppImages.cancel,
                    color: white,
                    height: 20,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  GestureDetector(
                    onTap: () {
                      SessionController().selectedCategory = "";
                      SessionController().selectedYear = "";
                      SessionController().make = "";
                      SessionController().model = "";
                      SessionController().selectedPart = "";
                      SessionController().selectedSubart = "";
                      SessionController().selectedLocation = "";
                      SessionController().selectedComminity = "";
                      SessionController().vinNumberBarcode = "";
                      widget.refreshUI();
                      Navigator.of(context).pop();
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Reset",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20), // Small gap
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(Routes.login.name);
                      Navigator.of(context).pop();
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Login",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20), // Small gap
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(Routes.userRegistration.name);
                      Navigator.of(context).pop();
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Register",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(Routes.helpCenter.name);
                    },
                    child: Align(
                      alignment: Alignment.center, // Horizontally center text
                      child: Text(
                        "Help Center",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20), // Small gap
                  GestureDetector(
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
                    child: Align(
                      alignment: Alignment.center, // Horizontally center text
                      child: Text(
                        "Term & Condition",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20), // Small gap
                  GestureDetector(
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
                    child: Align(
                      alignment: Alignment.center, // Horizontally center text
                      child: Text(
                        "Privacy",
                        style: AppTextStyle.bodyLargeWhite500,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                    child: DottedDivider(
                      color: white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImages.facebook,
                        height: 40,
                        width: 40,
                      ),
                      AppSpacing.width20,
                      Image.asset(
                        AppImages.linkedIn,
                        height: 40,
                        width: 40,
                      ),
                      AppSpacing.width20,
                      Image.asset(
                        AppImages.twitter,
                        height: 40,
                        width: 40,
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
