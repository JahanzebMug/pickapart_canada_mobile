import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';

class PasswardResetModeMobile extends StatelessWidget {
  const PasswardResetModeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    String registeredName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";
    return BaseLayout(
        isSingleChildScrollView: true,
        hasAppBar: true,
        onBackPress: () {
          context.pop(true);
        },
        child: Padding(
          padding: AppSpacing.paddingH20V40,
          child: Container(
            decoration: customContainerDecoration(borderRadius: 12),
            width: double.infinity,
            child: Padding(
              padding: AppSpacing.paddingH20V40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppImages.lock),
                  AppSpacing.height20,
                  Text(AppLabelMobile.passreset,
                      style: AppTextStyle.titleLargeBlack32),
                  AppSpacing.height10,
                  Text(
                    AppLabelMobile.welcome(
                      registeredName,
                    ),
                    style: AppTextStyle.bodySmall,
                  ),
                  AppSpacing.height20,
                  Text(AppLabelMobile.instructionsmall,
                      style: AppTextStyle.bodySmall),
                  Text(AppLabelMobile.instructionsmall1,
                      style: AppTextStyle.bodySmall),
                  AppSpacing.height20,
                  Center(
                    child: Padding(
                      padding: AppSpacing.paddingH20,
                      child: CustomButton(
                          height: 50,
                          width: double.infinity,
                          text: AppLabelMobile.hintMail,
                          borderRadius: 12,
                          textStyle: AppTextStyle.labelMedium,
                          onPressed: () {
                            context.pushNamed(
                              Routes.resetPasswardBy.name,
                              extra: 'email',
                            );
                          }),
                    ),
                  ),
                  // AppSpacing.height20,
                  // Center(
                  //   child: Padding(
                  //     padding: AppSpacing.paddingH20,
                  //     child: CustomButton(
                  //         height: 50,
                  //         width: double.infinity,
                  //         text: AppLabelMobile.hintPhone,
                  //         borderRadius: 12,
                  //         textStyle: AppTextStyle.labelMedium,
                  //         onPressed: () {
                  //           context.pushNamed(
                  //             Routes.resetPasswardBy.name,
                  //             extra: 'phone',
                  //           );
                  //         }),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ));
  }
}
