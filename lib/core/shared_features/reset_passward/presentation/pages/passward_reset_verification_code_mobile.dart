// ignore_for_file: must_be_immutable

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/shared_features/reset_passward/presentation/bloc/reset_pass_bloc.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import '../../../../../core/theme/colors.dart';

class PasswardResetVerificationCodeMobile extends StatefulWidget {
  String? passwardResetType = "";
  PasswardResetVerificationCodeMobile({super.key, this.passwardResetType});

  @override
  State<PasswardResetVerificationCodeMobile> createState() =>
      _PasswardResetVerificationCodeMobileState();
}

class _PasswardResetVerificationCodeMobileState
    extends State<PasswardResetVerificationCodeMobile> {
  // ---------------- State ----------------
  Timer? _timer; // nullable, always cancel before reuse
  int _remainingSeconds = 300;
  bool _isTimerActive = true;
  bool _navigated = false; // lock after successful navigation
  String _otp = "";
  String _otpId = ""; // keep OTP id across rebuilds

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  String registeredName =
      "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

  String? registeredEmail =
      MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) as String?;

  String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";

  // ---------------- Lifecycle ----------------
  @override
  void initState() {
    super.initState();

    // No account -> inform and redirect
    if (accId.isEmpty) {
      // Slight post-frame to ensure context is ready
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showMessageDialog(context, "You don't have account with this email");
        context.goNamed(Routes.userRegistration.name);
      });
      return;
    }

    // Kick off OTP generation once
    context.read<ResetPassBloc>().add(
          GenerateOtpCodeEvent(
            accId: accId,
            action: OPERATIONCODERESETPASS,
            email: SessionController().email,
            subVendorId: '',
          ),
        );

    _startTimer(); // start once
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  // ---------------- Timer Helpers ----------------
  void _startTimer() {
    _timer?.cancel(); // avoid duplicates
    setState(() {
      _isTimerActive = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_navigated) {
        // Once navigated, stop everything to avoid any race UI changes.
        timer.cancel();
        return;
      }
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _isTimerActive = false;
        });
        timer.cancel();
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs Sec Left";
  }

  // ---------------- Actions ----------------
  void _onVerifyPressed() {
    if (!_isTimerActive) return; // disabled state shows Resend

    // Basic guard against empty/short OTP
    final code = _otp.trim();
    if (code.length < 6) {
      showMessageDialog(context, "Please enter the 6-digit code.",
          isError: true);
      return;
    }
    if (_otpId.isEmpty) {
      showMessageDialog(
          context, "Code not ready yet. Please wait a moment and try again.",
          isError: true);
      return;
    }

    context.read<ResetPassBloc>().add(
          VerifyOtpCodeEvent(
            otp: code,
            otpId: _otpId,
            operationCode: OPERATIONCODERESETPASS,
          ),
        );
  }

  void _onResendPressed() {
    // Generate new OTP and reset timer
    context.read<ResetPassBloc>().add(
          GenerateOtpCodeEvent(
            accId: accId,
            action: OPERATIONCODERESETPASS,
            email: SessionController().email,
            subVendorId: '',
          ),
        );

    _timer?.cancel();
    setState(() {
      _remainingSeconds = 300;
      _isTimerActive = true;
      _navigated = false; // clean slate
      _otp = "";
      otpController.clear();
    });
    _startTimer();
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    // Important: if we already navigated, keep showing the main card until route changes.
    final showTimeoutView = !_isTimerActive && !_navigated;

    return BaseLayout(
      hasAppBar: true,
      isSingleChildScrollView: true,
      onBackPress: () => context.pop(true),
      child: Padding(
        padding: AppSpacing.paddingH20V40,
        child: showTimeoutView
            ? _buildTimeoutCard()
            : BlocConsumer<ResetPassBloc, ResetPassState>(
                listener: (context, state) {
                  if (state is GenerateOtpErrorState) {
                    showMessageDialog(context, state.error, isError: true);
                  } else if (state is VerifyotpErrorState) {
                    showMessageDialog(context, state.error, isError: true);
                  } else if (state is GenerateSuccessState) {
                    _otpId = state.resetPasswardGenerateOtpEntity.otpId;
                    SessionController().otpId =
                        state.resetPasswardGenerateOtpEntity.otpId;
                  } else if (state is VerifyotpSuccessState) {
                    if (state.resetPassVerifyOtpEntity.status == true) {
                      _timer?.cancel();
                      _navigated = true;
                      if (!mounted) return;
                      context.pushNamed(
                        Routes.setNewPassward.name,
                        extra: widget.passwardResetType,
                      );
                    } else {
                      showMessageDialog(
                        context,
                        state.resetPassVerifyOtpEntity.message,
                        isError: true,
                      );
                    }
                  }
                },
                builder: (context, state) {
                  final bool isButtonLoading = state is VerifyotpLoadingState;

                  return Container(
                    decoration: customContainerDecoration(borderRadius: 12),
                    width: double.infinity,
                    child: Padding(
                      padding: AppSpacing.paddingH20V40,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(AppImages.veri),
                          AppSpacing.height20,
                          Text(
                            AppLabelMobile.passreset,
                            style: AppTextStyle.titleLargeBlack32,
                          ),
                          AppSpacing.height10,
                          Text(
                            AppLabelMobile.hello(registeredName),
                            style: AppTextStyle.bodySmall,
                          ),
                          AppSpacing.height20,

                          // Instruction block by type
                          widget.passwardResetType == "email"
                              ? Column(
                                  children: [
                                    Text(
                                      AppLabelMobile.emailCodePrompt,
                                      style: AppTextStyle.bodySmall,
                                    ),
                                    Text(
                                      AppLabelMobile.emailCodeDetails(
                                          registeredEmail ?? ""),
                                      style: AppTextStyle.bodySmall,
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    Text(
                                      AppLabelMobile.phoneCodePrompt,
                                      style: AppTextStyle.bodySmall,
                                    ),
                                    Text(
                                      AppLabelMobile.phoneCodeDetails(
                                          "{register phone number}"),
                                      style: AppTextStyle.bodySmall,
                                    ),
                                  ],
                                ),
                          AppSpacing.height20,

                          // OTP Input
                          Pinput(
                            controller: otpController,
                            length: 6,
                            defaultPinTheme: PinTheme(
                              width: 50,
                              height: 40,
                              decoration: BoxDecoration(
                                border: Border.all(color: primaryColor),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              textStyle: AppTextStyle.bodySmall,
                            ),
                            onCompleted: (val) => _otp = val,
                            onChanged: (val) => _otp = val,
                          ),
                          AppSpacing.height20,

                          // Timer
                          Text(
                            _formatTime(_remainingSeconds),
                            style: AppTextStyle.labelSmall,
                          ),
                          AppSpacing.height20,

                          // Verify / Resend Button
                          Center(
                            child: CustomButton(
                              isLoading: isButtonLoading,
                              width: double.infinity,
                              text: _isTimerActive
                                  ? AppLabelMobile.verify
                                  : AppLabelMobile.resend,
                              borderRadius: 12,
                              textStyle: AppTextStyle.labelMedium,
                              onPressed: _isTimerActive
                                  ? _onVerifyPressed
                                  : _onResendPressed,
                            ),
                          ),

                          AppSpacing.height20,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                AppLabelMobile.didNotReceiveEmail,
                                style: AppTextStyle.labelMedium
                                    .copyWith(color: appTheme),
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (_isTimerActive) {
                                    return; // only allow when expired
                                  }
                                  _onResendPressed();
                                },
                                child: Text(
                                  AppLabelMobile.resend,
                                  style: AppTextStyle.labelMedium
                                      .copyWith(color: primaryColor),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  // ---------------- Widgets ----------------
  Widget _buildTimeoutCard() {
    return Center(
      child: Container(
        height: 400,
        width: double.infinity,
        decoration: customContainerDecoration(borderRadius: 12),
        child: Padding(
          padding: AppSpacing.paddingH20V20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.person, size: 100),
              AppSpacing.height20,
              Text(AppLabelMobile.timeOut,
                  style: AppTextStyle.titleLargeBlack32),
              AppSpacing.height20,
              Text(
                AppLabelMobile.welcome(registeredName),
                style: AppTextStyle.bodySmall,
              ),
              AppSpacing.height20,
              Row(
                children: [
                  Text(
                    AppLabelMobile.yourEmailVerificationExpired,
                    style: AppTextStyle.bodySmall,
                  ),
                  Text(
                    AppLabelMobile.yourEmailVerificationExpired1,
                    style: AppTextStyle.bodySmall.copyWith(color: dangerColor),
                  ),
                ],
              ),
              AppSpacing.height20,
              Text(
                _formatTime(_remainingSeconds),
                style: AppTextStyle.bodySmall.copyWith(color: dangerColor),
              ),
              AppSpacing.height20,
              Center(
                child: CustomButton(
                  width: double.infinity,
                  text: AppLabelMobile.resend,
                  borderRadius: 12,
                  textStyle: AppTextStyle.labelMedium,
                  onPressed: _onResendPressed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
