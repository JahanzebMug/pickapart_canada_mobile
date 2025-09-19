// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/future_dialogue.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_inventory_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_make_model_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/vehicle_parts_subparts_local_datasource.dart';
import 'package:picksapart/features/common/login/presentation/bloc/login_user_bloc.dart';
import 'package:picksapart/features/common/verification_code/presentation/bloc/verification_code_bloc.dart';

class LoginMobile extends StatefulWidget {
  const LoginMobile({super.key});

  @override
  State<LoginMobile> createState() => _LoginMobileState();
}

class _LoginMobileState extends State<LoginMobile> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwarController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginUserBloc, LoginUserState>(
      listener: (context, state) {
        if (state is LoginFailureState) {
          showMessageDialog(context, state.message, isError: true);
        } else if (state is LoginSuccessState) {
          _handleLoginSuccess(state);
        }
      },
      builder: (context, state) {
        final bool isButtonLoading =
            state is LoginLoadingState || state is GetProfilesByIdLoading;
        bool isCheck = false;
        if (state is RememberMeToggledState) {
          isCheck = state.isRememberMeChecked;
        }
        return WillPopScope(
          onWillPop: () async {
            return false;
          },
          child: BaseLayout(
              hasAppBar: true,
              isSingleChildScrollView: true,
              onBackPress: () async {
                context.pushReplacementNamed(Routes.home.name);
              },
              child: Center(
                child: Padding(
                  padding: AppSpacing.paddingH10V40,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImages.appIdentity,
                        width: 180,
                      ),
                      AppSpacing.height40,
                      Text(AppLabelMobile.welcomeBack,
                          style: AppTextStyle.titleLarge25),
                      AppSpacing.height20,
                      Text(AppLabelMobile.enterYourEmailPassToLogin,
                          style: AppTextStyle.titleSmall),
                      AppSpacing.height20,
                      Container(
                        width: double.infinity,
                        decoration: customContainerDecoration(borderRadius: 12),
                        child: Padding(
                          padding: AppSpacing.paddingH10V20,
                          child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(AppLabelMobile.email,
                                    style: AppTextStyle.bodySmall),
                                AppSpacing.height10,
                                CustomTextField(
                                  hintText: AppLabelMobile.enterRegEmail,
                                  outlineBorderColorl: primaryColor,
                                  validator:
                                      ValidationHelpers().emptyStringValidator,
                                  controller: emailController,
                                ),
                                AppSpacing.height20,
                                Text(AppLabelMobile.pass,
                                    style: AppTextStyle.bodySmall),
                                AppSpacing.height10,
                                CustomTextField(
                                  isPassword: true,
                                  hintText: AppLabelMobile.enterPass,
                                  outlineBorderColorl: primaryColor,
                                  validator:
                                      ValidationHelpers().emptyStringValidator,
                                  controller: passwarController,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Checkbox(
                                      activeColor: primaryColor,
                                      value: isCheck,
                                      onChanged: (_) {
                                        context
                                            .read<LoginUserBloc>()
                                            .add(ToggleRememberMeEvent());
                                      },
                                    ),
                                    Text(AppLabelMobile.remeberMe,
                                        style: AppTextStyle.bodySmall),
                                    TextButton(
                                        onPressed: () {
                                          context.pushNamed(
                                            Routes.resetPassward.name,
                                          );
                                        },
                                        child: Text(AppLabelMobile.forgotPass,
                                            style: AppTextStyle.titleSmall)),
                                  ],
                                ),
                                AppSpacing.height20,
                                Center(
                                  child: CustomButton(
                                    width: double.infinity,
                                    text: AppLabelMobile.login,
                                    borderRadius: 12,
                                    textStyle: AppTextStyle.labelMedium,
                                    isLoading: isButtonLoading,
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        context.read<LoginUserBloc>().add(
                                            LoginEvent(
                                                email:
                                                    emailController.text.trim(),
                                                passward: passwarController.text
                                                    .trim(),
                                                accId: ""));
                                      }
                                    },
                                  ),
                                ),
                                AppSpacing.height20,
                                GestureDetector(
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.userRegistration.name,
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(AppLabelMobile.dontHaveAccount,
                                          style: AppTextStyle.bodySmall),
                                      Text(AppLabelMobile.register,
                                          style: AppTextStyle.titleSmall)
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )),
        );
      },
    );
  }

  void _handleLoginSuccess(LoginSuccessState state) {
    final account = state.loginEntity.account;

    // Avoid scheduling callback if not mounted already
    if (!mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      final accountType = account.accountType;

      if (state.loginEntity.status == true &&
          account.systemState.stateName == AccountStates.verified) {
        if (accountType == AccountTypes.garage ||
            accountType == AccountTypes.str) {
          if (!mounted) return;

          context.goNamed(Routes.home.name);

          await serviceLocator<VehicleMakeModelLocalDataSource>().clear();
          serviceLocator<VehiclePartsLocalDataSource>().clear();
          await serviceLocator<InventoryCategoryLocalDataSource>().clear();
        } else if (accountType == AccountTypes.vendor) {
          if (!mounted) return;
          context.goNamed(Routes.checkProfileVerificationSection.name);
        } else {
          if (!mounted) return;
          context.goNamed(Routes.home.name);
        }
      } else if (account.systemState.stateName == AccountStates.unVerified) {
        final confirmed = await showCustomConfirmationDialog(
          context: context,
          title: "You Are Not Verified",
          message:
              "Please complete the email verification process to continue.",
          confirmText: "Continue",
        );

        if (!mounted) return;

        if (confirmed == true) {
          context.read<VerificationCodeBloc>().add(
                GenerateVerificationCodeEvent(
                  accId: account.accId,
                  action: OPERATIONCODE,
                  email: account.email,
                  subVendorId: "",
                ),
              );

          context.pushNamed(Routes.otpVerification.name);
        }
      }
    });
  }
}
