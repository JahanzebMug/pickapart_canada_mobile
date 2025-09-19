// ignore_for_file: must_be_immutable

// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:picksapart/core/services/hive/main_box.dart';
// import 'package:picksapart/core/sessions_controllers/session_controller.dart';
// import 'package:picksapart/core/constant/app_images.dart';
// import 'package:picksapart/core/constant/app_labels_mobile.dart';
// import 'package:picksapart/core/constant/app_spacing.dart';
// import 'package:picksapart/core/constant/common_strings.dart';
// import 'package:picksapart/core/constant/util.dart';
// import 'package:picksapart/core/routing/route_enums.dart';
// import 'package:picksapart/core/theme/app_text_styles.dart';
// import 'package:picksapart/core/utils/show_message_dialogue.dart';
// import 'package:picksapart/core/widgets/common/base_layout.dart';
// import 'package:picksapart/core/widgets/common/custom_button.dart';
// import 'package:picksapart/features/common/verification_code/presentation/bloc/verification_code_bloc.dart';
// import 'package:pinput/pinput.dart';

// class MobileVerificationCodeScreen extends StatefulWidget {
//   const MobileVerificationCodeScreen({
//     super.key,
//   });

//   @override
//   State<MobileVerificationCodeScreen> createState() =>
//       _MobileVerificationCodeScreenState();
// }

// class _MobileVerificationCodeScreenState
//     extends State<MobileVerificationCodeScreen> {
//   String name =
//       "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name)} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name)}";
//   String email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name);
//   late Timer _timer;
//   int _remainingSeconds = 300;
//   bool _isTimerActive = true;
//   GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   TextEditingController otpController = TextEditingController();

//   String otp = "";
//   @override
//   void initState() {
//     super.initState();

//     _startTimer();
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_remainingSeconds > 0) {
//         setState(() {
//           _remainingSeconds--;
//         });
//       } else {
//         setState(() {
//           _isTimerActive = false;
//         });
//         _timer.cancel();
//       }
//     });
//   }

//   String _formatTime(int seconds) {
//     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
//     final secs = (seconds % 60).toString().padLeft(2, '0');
//     return "$minutes:$secs Sec Left";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<VerificationCodeBloc, VerificationCodeState>(
//       listener: (context, state) {
//         if (state is GenerateVerificationCodeFailureState) {
//           showMessageDialog(context, state.message, isError: true);
//         } else if (state is VerifyOtpFailureState) {
//           showMessageDialog(context, state.error, isError: true);
//         } else if (state is VerifyOtpSuccessState) {
//           showMessageDialog(context, state.verifyOtpEntity.message,
//               isError: false);

//           if (state.verifyOtpEntity.status == true) {
//             context.goNamed(
//               Routes.login.name,
//             );
//           }
//         }
//       },
//       builder: (context, state) {
//         final bool isButtonLoading = state is VerifyOtpLoadingState;
//         //  bool status = false;
//         if (state is VerifyOtpSuccessState) {
//           //  status = state.verifyOtpEntity.status;
//         }
//         return BaseLayout(
//             isSingleChildScrollView: true,
//             hasAppBar: true,
//             onBackPress: () {
//               Navigator.pop(context);
//             },
//             child: Center(
//                 child: Padding(
//               padding: AppSpacing.paddingH20V40,
//               child:

//                   // status == true
//                   //     ? Center(
//                   //         child: Container(
//                   //           height: 400,
//                   //           width: double.infinity,
//                   //           decoration: customContainerDecoration(borderRadius: 12),
//                   //           child: Padding(
//                   //             padding: AppSpacing.paddingH20V40,
//                   //             child: Column(
//                   //               crossAxisAlignment: CrossAxisAlignment.center,
//                   //               children: [
//                   //                 SvgPicture.asset(
//                   //                   AppImages.done,
//                   //                   height: 40,
//                   //                   width: 40,
//                   //                 ),
//                   //                 AppSpacing.height20,
//                   //                 Text(
//                   //                   AppLabelMobile.verified,
//                   //                   style: Theme.of(context)
//                   //                       .textTheme
//                   //                       .titleLarge!
//                   //                       .copyWith(
//                   //                           fontWeight: FontWeight.w400,
//                   //                           color: blackTextColor),
//                   //                 ),
//                   //                 AppSpacing.height20,
//                   //                 Text(
//                   //                   AppLabelMobile.welcome(
//                   //                     name,
//                   //                   ),
//                   //                   style: AppTextStyle.bodySmall,
//                   //                 ),
//                   //                 AppSpacing.height20,
//                   //                 Row(
//                   //                   children: [
//                   //                     Text(
//                   //                       AppLabelMobile.yourEmailIsSuccessfully,
//                   //                       style: AppTextStyle.bodySmall,
//                   //                     ),
//                   //                     Text(
//                   //                       AppLabelMobile.verified,
//                   //                       style: Theme.of(context)
//                   //                           .textTheme
//                   //                           .bodySmall!
//                   //                           .copyWith(color: primaryColor),
//                   //                     ),
//                   //                   ],
//                   //                 ),
//                   //                 AppSpacing.height20,
//                   //                 Text(
//                   //                   _formatTime(_remainingSeconds),
//                   //                   style: AppTextStyle.bodySmall,
//                   //                 ),
//                   //                 AppSpacing.height20,
//                   //                 Center(
//                   //                   child: CustomButton(
//                   //                       width: double.infinity,
//                   //                       text: AppLabelMobile.gotoSignIn,
//                   //                       borderRadius: 12,
//                   //                       textStyle: AppTextStyle.labelMedium,
//                   //                       onPressed: () {
//                   //                         context.goNamed(
//                   //                           Routes.login.name,
//                   //                         );
//                   //                       }),
//                   //                 ),
//                   //               ],
//                   //             ),
//                   //           ),
//                   //         ),
//                   //       )
//                   //     :

//                   _isTimerActive
//                       ? Container(
//                           width: double.infinity,
//                           decoration:
//                               customContainerDecoration(borderRadius: 12),
//                           child: Padding(
//                             padding: AppSpacing.paddingH20V40,
//                             child: Form(
//                               key: formKey,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   SvgPicture.asset(
//                                     AppImages.veri,
//                                     height: 40,
//                                     width: 40,
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     AppLabelMobile.verificationText,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .titleLarge!
//                                         .copyWith(
//                                             fontWeight: FontWeight.w400,
//                                             color: blackTextColor),
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     AppLabelMobile.welcome(
//                                       name,
//                                     ),
//                                     style: AppTextStyle.bodySmall,
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     AppLabelMobile.enterVerificationCode,
//                                     style: AppTextStyle.bodySmall,
//                                   ),
//                                   Text(
//                                     AppLabelMobile.actualMail(email),
//                                     style: AppTextStyle.bodySmall,
//                                   ),
//                                   AppSpacing.height20,
//                                   Pinput(
//                                     length: 6,
//                                     defaultPinTheme: PinTheme(
//                                         width: 50,
//                                         height: 40,
//                                         decoration: BoxDecoration(
//                                           border:
//                                               Border.all(color: primaryColor),
//                                           borderRadius:
//                                               BorderRadius.circular(6),
//                                         ),
//                                         textStyle: AppTextStyle.displayRegular),
//                                     onCompleted: (val) {
//                                       otp = val;
//                                     },
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     _formatTime(_remainingSeconds),
//                                     style: AppTextStyle.labelSmall,
//                                   ),
//                                   AppSpacing.height20,
//                                   Center(
//                                     child: CustomButton(
//                                         width: double.infinity,
//                                         text: AppLabelMobile.verify,
//                                         isLoading: isButtonLoading,
//                                         borderRadius: 12,
//                                         textStyle: Theme.of(context)
//                                             .textTheme
//                                             .labelMedium,
//                                         onPressed: () {
//                                           if (formKey.currentState!
//                                               .validate()) {
//                                             context
//                                                 .read<VerificationCodeBloc>()
//                                                 .add(
//                                                   VerifyOtpEvent(
//                                                     otp: otp,
//                                                     otpId: SessionController()
//                                                         .otpId,
//                                                     operationCode:
//                                                         OPERATIONCODE,
//                                                   ),
//                                                 );
//                                           }
//                                         }),
//                                   ),
//                                   AppSpacing.height20,
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceAround,
//                                     children: [
//                                       Text(
//                                         AppLabelMobile.didNotReceiveEmail,
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .labelMedium!
//                                             .copyWith(
//                                                 color: appTheme, fontSize: 13),
//                                       ),
//                                       TextButton(
//                                         onPressed: () {
//                                           context
//                                               .read<VerificationCodeBloc>()
//                                               .add(
//                                                 GenerateVerificationCodeEvent(
//                                                     accId: SessionController()
//                                                         .accountId,
//                                                     action: OPERATIONCODE,
//                                                     email: SessionController()
//                                                         .email,
//                                                     subVendorId: ""),
//                                               );
//                                         },
//                                         child: Text(
//                                           AppLabelMobile.resend,
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .labelMedium!
//                                               .copyWith(color: primaryColor),
//                                         ),
//                                       )
//                                     ],
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         )
//                       : Center(
//                           child: Container(
//                             width: double.infinity,
//                             decoration:
//                                 customContainerDecoration(borderRadius: 12),
//                             child: Padding(
//                               padding: AppSpacing.paddingH20V40,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   SvgPicture.asset(
//                                     AppImages.timer,
//                                     height: 40,
//                                     width: 40,
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     AppLabelMobile.timeOut,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .titleLarge!
//                                         .copyWith(
//                                             fontWeight: FontWeight.w400,
//                                             color: blackTextColor),
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     AppLabelMobile.welcome(
//                                       name,
//                                     ),
//                                     style: AppTextStyle.bodySmall,
//                                   ),
//                                   AppSpacing.height20,
//                                   Row(
//                                     children: [
//                                       Text(
//                                         AppLabelMobile
//                                             .yourEmailVerificationExpired,
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodySmall,
//                                       ),
//                                       Text(
//                                         AppLabelMobile
//                                             .yourEmailVerificationExpired1,
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodySmall!
//                                             .copyWith(color: dangerColor),
//                                       ),
//                                     ],
//                                   ),
//                                   AppSpacing.height20,
//                                   Text(
//                                     _formatTime(_remainingSeconds),
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall!
//                                         .copyWith(color: dangerColor),
//                                   ),
//                                   AppSpacing.height20,
//                                   Center(
//                                     child: CustomButton(
//                                         width: double.infinity,
//                                         isLoading: isButtonLoading,
//                                         text: AppLabelMobile.resend,
//                                         borderRadius: 12,
//                                         textStyle: Theme.of(context)
//                                             .textTheme
//                                             .labelMedium,
//                                         onPressed: () {
//                                           context
//                                               .read<VerificationCodeBloc>()
//                                               .add(
//                                                 GenerateVerificationCodeEvent(
//                                                     accId: SessionController()
//                                                         .accountId,
//                                                     action: OPERATIONCODE,
//                                                     email: SessionController()
//                                                         .email,
//                                                     subVendorId: ""),
//                                               );
//                                           setState(() {
//                                             _remainingSeconds = 300;
//                                             _isTimerActive = true;
//                                           });
//                                           _startTimer();
//                                         }),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//             )));
//       },
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/common/verification_code/presentation/bloc/verification_code_bloc.dart';
import 'package:pinput/pinput.dart';

class MobileVerificationCodeScreen extends StatefulWidget {
  const MobileVerificationCodeScreen({super.key});

  @override
  State<MobileVerificationCodeScreen> createState() =>
      _MobileVerificationCodeScreenState();
}

class _MobileVerificationCodeScreenState
    extends State<MobileVerificationCodeScreen> {
  late String name;
  late String email;

  Timer? _timer;
  int _remainingSeconds = 300;
  bool _isTimerActive = true;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  String _otp = "";

  @override
  void initState() {
    super.initState();
    final first =
        (MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? '').toString();
    final last =
        (MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? '').toString();
    name = [first, last].where((s) => s.trim().isNotEmpty).join(' ').trim();
    if (name.isEmpty) name = 'User';

    email =
        (MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? '').toString();

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  void _startTimer() {
    // Cancel any previous timer before starting a new one
    _timer?.cancel();
    _isTimerActive = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        setState(() {
          _isTimerActive = false;
        });
        _timer?.cancel();
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs Sec Left";
  }

  Widget _safeSvg(String asset, {double size = 40}) {
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      // If asset missing, prevent crash by providing a builder fallback
      placeholderBuilder: (_) => SizedBox(width: size, height: size),
    );
  }

  TextStyle _tsOr(TextStyle? a, TextStyle b) => a ?? b;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocConsumer<VerificationCodeBloc, VerificationCodeState>(
      listener: (context, state) async {
        if (!mounted) return;

        if (state is GenerateVerificationCodeFailureState) {
          showMessageDialog(context, state.message, isError: true);
        } else if (state is VerifyOtpFailureState) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is VerifyOtpSuccessState) {
          showMessageDialog(context, state.verifyOtpEntity.message,
              isError: false);

          if (state.verifyOtpEntity.status == true && mounted) {
            context.goNamed(Routes.login.name);
          }
        }
      },
      builder: (context, state) {
        final bool isButtonLoading = state is VerifyOtpLoadingState;

        return BaseLayout(
          isSingleChildScrollView: true,
          hasAppBar: true,
          onBackPress: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
          child: Center(
            child: Padding(
              padding: AppSpacing.paddingH20V40,
              child: _isTimerActive
                  ? Container(
                      width: double.infinity,
                      decoration: customContainerDecoration(borderRadius: 12),
                      child: Padding(
                        padding: AppSpacing.paddingH20V40,
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _safeSvg(AppImages.veri),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.verificationText,
                                style: _tsOr(
                                  textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: blackTextColor,
                                  ),
                                  AppTextStyle.titleLarge,
                                ),
                              ),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.welcome(name),
                                style: _tsOr(textTheme.bodySmall,
                                    AppTextStyle.bodySmall),
                              ),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.enterVerificationCode,
                                style: _tsOr(textTheme.bodySmall,
                                    AppTextStyle.bodySmall),
                              ),
                              if (email.isNotEmpty)
                                Text(
                                  AppLabelMobile.actualMail(email),
                                  style: _tsOr(textTheme.bodySmall,
                                      AppTextStyle.bodySmall),
                                ),
                              AppSpacing.height20,
                              Pinput(
                                length: 6,
                                controller: otpController,
                                defaultPinTheme: PinTheme(
                                  width: 50,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: primaryColor),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  textStyle: AppTextStyle.displayRegular,
                                ),
                                onCompleted: (val) => _otp = val,
                              ),
                              AppSpacing.height20,
                              Text(
                                _formatTime(_remainingSeconds),
                                style: _tsOr(textTheme.labelSmall,
                                    AppTextStyle.labelSmall),
                              ),
                              AppSpacing.height20,
                              Center(
                                child: CustomButton(
                                  width: double.infinity,
                                  text: AppLabelMobile.verify,
                                  isLoading: isButtonLoading,
                                  borderRadius: 12,
                                  textStyle: _tsOr(textTheme.labelMedium,
                                      AppTextStyle.labelMedium),
                                  onPressed: () {
                                    FocusScope.of(context).unfocus();
                                    final value = otpController.text.trim();
                                    if (value.length != 6) {
                                      showMessageDialog(context,
                                          "Please enter the 6-digit code.",
                                          isError: true);
                                      return;
                                    }
                                    _otp = value;

                                    context.read<VerificationCodeBloc>().add(
                                          VerifyOtpEvent(
                                            otp: _otp,
                                            otpId: SessionController().otpId,
                                            operationCode: OPERATIONCODE,
                                          ),
                                        );
                                  },
                                ),
                              ),
                              AppSpacing.height20,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    AppLabelMobile.didNotReceiveEmail,
                                    style: _tsOr(
                                      textTheme.labelMedium?.copyWith(
                                          color: appTheme, fontSize: 13),
                                      AppTextStyle.labelMedium.copyWith(
                                          fontSize: 13, color: appTheme),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      context.read<VerificationCodeBloc>().add(
                                            GenerateVerificationCodeEvent(
                                              accId:
                                                  SessionController().accountId,
                                              action: OPERATIONCODE,
                                              email: SessionController().email,
                                              subVendorId: "",
                                            ),
                                          );
                                    },
                                    child: Text(
                                      AppLabelMobile.resend,
                                      style: _tsOr(
                                        textTheme.labelMedium
                                            ?.copyWith(color: primaryColor),
                                        AppTextStyle.labelMedium
                                            .copyWith(color: primaryColor),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Container(
                        width: double.infinity,
                        decoration: customContainerDecoration(borderRadius: 12),
                        child: Padding(
                          padding: AppSpacing.paddingH20V40,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _safeSvg(AppImages.timer),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.timeOut,
                                style: _tsOr(
                                  textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: blackTextColor,
                                  ),
                                  AppTextStyle.titleLarge,
                                ),
                              ),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.welcome(name),
                                style: _tsOr(textTheme.bodySmall,
                                    AppTextStyle.bodySmall),
                              ),
                              AppSpacing.height20,
                              Row(
                                children: [
                                  Text(
                                    AppLabelMobile.yourEmailVerificationExpired,
                                    style: _tsOr(textTheme.bodySmall,
                                        AppTextStyle.bodySmall),
                                  ),
                                  Text(
                                    AppLabelMobile
                                        .yourEmailVerificationExpired1,
                                    style: _tsOr(
                                      textTheme.bodySmall
                                          ?.copyWith(color: dangerColor),
                                      AppTextStyle.bodySmall
                                          .copyWith(color: dangerColor),
                                    ),
                                  ),
                                ],
                              ),
                              AppSpacing.height20,
                              Text(
                                _formatTime(_remainingSeconds),
                                style: _tsOr(
                                  textTheme.bodySmall
                                      ?.copyWith(color: dangerColor),
                                  AppTextStyle.bodySmall
                                      .copyWith(color: dangerColor),
                                ),
                              ),
                              AppSpacing.height20,
                              Center(
                                child: CustomButton(
                                  width: double.infinity,
                                  isLoading: isButtonLoading,
                                  text: AppLabelMobile.resend,
                                  borderRadius: 12,
                                  textStyle: _tsOr(textTheme.labelMedium,
                                      AppTextStyle.labelMedium),
                                  onPressed: () {
                                    context.read<VerificationCodeBloc>().add(
                                          GenerateVerificationCodeEvent(
                                            accId:
                                                SessionController().accountId,
                                            action: OPERATIONCODE,
                                            email: SessionController().email,
                                            subVendorId: "",
                                          ),
                                        );

                                    setState(() {
                                      _remainingSeconds = 300;
                                    });

                                    _startTimer();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
