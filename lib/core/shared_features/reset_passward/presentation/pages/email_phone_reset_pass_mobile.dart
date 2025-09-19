// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';

class EmailPhoneResetPasswardMobile extends StatefulWidget {
  String passwardResetType;
  EmailPhoneResetPasswardMobile({super.key, this.passwardResetType = ""});

  @override
  State<EmailPhoneResetPasswardMobile> createState() =>
      _EmailPhoneResetPasswardMobileState();
}

class _EmailPhoneResetPasswardMobileState
    extends State<EmailPhoneResetPasswardMobile> {
  TextEditingController textfieldController = TextEditingController();

  String registeredName =
      "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

  String registeredEmail = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name);

  @override
  void initState() {
    textfieldController.text = registeredEmail;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      hasAppBar: true,
      isSingleChildScrollView: true,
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
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(widget.passwardResetType == "email"
                    ? AppImages.mail
                    : AppImages.phone),
                AppSpacing.height20,
                Text(
                  AppLabelMobile.passreset,
                  style: AppTextStyle.titleLargeBlack32,
                ),
                AppSpacing.height10,
                Text(
                  AppLabelMobile.hello(
                    registeredName,
                  ),
                  style: AppTextStyle.bodySmall,
                ),
                AppSpacing.height20,
                Text(AppLabelMobile.enterRegisteredEmailsmall,
                    style: AppTextStyle.bodySmall),
                Text(AppLabelMobile.enterRegisteredEmailsmall1,
                    style: AppTextStyle.bodySmall),
                AppSpacing.height20,
                CustomTextField(
                    controller: textfieldController,
                    hintText: widget.passwardResetType == "email"
                        ? AppLabelMobile.enterRegEmail
                        : AppLabelMobile.enterRegisteredPhoneNumber1),
                AppSpacing.height20,
                Center(
                  child: Padding(
                    padding: AppSpacing.paddingH20,
                    child: CustomButton(
                        height: 50,
                        width: double.infinity,
                        text: widget.passwardResetType == "email"
                            ? AppLabelMobile.sendEmail
                            : AppLabelMobile.sendMessage,
                        borderRadius: 12,
                        textStyle: AppTextStyle.labelMedium,
                        onPressed: () {
                          SessionController().email = textfieldController.text;
                          context.pushNamed(
                            Routes.resetPasswardVerificationCode.name,
                            extra: widget.passwardResetType == "email"
                                ? "email"
                                : "phone",
                          );
                        }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
