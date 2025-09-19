

// ignore_for_file: must_be_immutable, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/shared_features/reset_passward/presentation/bloc/reset_pass_bloc.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/passward_strength_ins.dart';

class SetNewPasswardMobile extends StatefulWidget {
  String? passwardResetType = "";
  SetNewPasswardMobile({super.key, this.passwardResetType});

  @override
  State<SetNewPasswardMobile> createState() => _SetNewPasswardMobileState();
}

class _SetNewPasswardMobileState extends State<SetNewPasswardMobile> {
  final String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
  final TextEditingController passwardController = TextEditingController();
  final TextEditingController newPasswardController = TextEditingController();

  final String? firstName =
      MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name);
  final String? lastName = MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    newPasswardController.dispose();
    passwardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      isSingleChildScrollView: true,
      hasAppBar: true,
      onBackPress: () => context.pop(true),
      child: BlocConsumer<ResetPassBloc, ResetPassState>(
        listener: (context, state) async {
          if (state is ResetPasswardErrorState) {
            if (!mounted) return;
            showMessageDialog(context, state.error, isError: true);
          } else if (state is ResetPasswardSuccessState) {
            if (!mounted) return;
            showMessageDialog(
              context,
              state.resetPasswardEntity.message,
              isError: false,
            );

            if (state.resetPasswardEntity.status == true && mounted) {
              await MainBoxMixin().logoutBox();
              context.goNamed(
                Routes.login.name,
                extra: {'clearStack': true},
              );
            }
          }
        },
        builder: (context, state) {
          final bool isButtonLoading = state is ResetPasswardLoadingState;

          return Container(
            margin: AppSpacing.paddingH20V40,
            width: double.infinity,
            decoration: customContainerDecoration(borderRadius: 12),
            child: Padding(
              padding: AppSpacing.paddingH20V40,
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppImages.unlock),
                    AppSpacing.height20,
                    Text(
                      AppLabelMobile.passreset,
                      style: AppTextStyle.titleLargeBlack32,
                    ),
                    AppSpacing.height10,
                    Text(
                      AppLabelMobile.hello("$firstName $lastName"),
                      style: AppTextStyle.bodySmall,
                    ),
                    AppSpacing.height20,

                    // New Password
                    CustomTextField(
                      controller: passwardController,
                      isPassword: true,
                      hintText: AppLabelMobile.enterNewPasswordLabel,
                      validator: ValidationHelpers().emptyStringValidator,
                    ),
                    AppSpacing.height20,

                    // Confirm Password
                    CustomTextField(
                      controller: newPasswardController,
                      isPassword: true,
                      hintText: AppLabelMobile.confirmNewPassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Confirm password is required';
                        }
                        if (value != passwardController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    AppSpacing.height20,

                    const PasswordStrengthText(
                      normalText1: "Password should be",
                      boldText1: "8 to 15 characters",
                      normalText2: " with at least one special character",
                      boldText2: "(*[@#%^&+=])",
                      normalText3:
                          ", one numeric, one small case and one upper case letter",
                      boldText3: "(i.e Abcd@123)",
                    ),
                    AppSpacing.height20,

                    // Save Button
                    CustomButton(
                      isLoading: isButtonLoading,
                      width: double.infinity,
                      text: AppLabelMobile.saveNewPassword,
                      borderRadius: 12,
                      textStyle: AppTextStyle.labelMedium,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<ResetPassBloc>().add(
                                ResetPasswardEvent(
                                  accId: accId,
                                  otpId: SessionController().otpId,
                                  subVendorID: "",
                                  passward: passwardController.text,
                                ),
                              );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
