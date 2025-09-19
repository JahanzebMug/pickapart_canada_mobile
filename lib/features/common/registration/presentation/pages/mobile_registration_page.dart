// //=========================== Registration Page (Mobile) ===========================
// // ignore_for_file: unused_field

// import 'dart:io';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:password_strength_indicator/password_strength_indicator.dart';
// import 'package:picksapart/core/services/notification_service.dart';

// import 'package:picksapart/core/sessions_controllers/session_controller.dart';
// import 'package:picksapart/core/constant/app_images.dart';
// import 'package:picksapart/core/constant/app_labels_mobile.dart';
// import 'package:picksapart/core/constant/app_spacing.dart';
// import 'package:picksapart/core/constant/util.dart';
// import 'package:picksapart/core/helper/validators.dart';
// import 'package:picksapart/core/routing/route_enums.dart';
// import 'package:picksapart/core/theme/app_text_styles.dart';
// import 'package:picksapart/core/utils/show_message_dialogue.dart';
// import 'package:picksapart/core/widgets/common/base_layout.dart';
// import 'package:picksapart/core/widgets/common/custom_button.dart';
// import 'package:picksapart/core/widgets/common/custom_text_field.dart';
// import 'package:picksapart/core/widgets/common/passward_strength_ins.dart';
// import 'package:picksapart/core/widgets/common/country_picker.dart';
// import 'package:picksapart/features/common/registration/presentation/bloc/registration_bloc.dart';

// class MobileRegistrationPage extends StatefulWidget {
//   const MobileRegistrationPage({super.key});

//   @override
//   State<MobileRegistrationPage> createState() => _MobileRegistrationPageState();
// }

// class _MobileRegistrationPageState extends State<MobileRegistrationPage> {
//   final NotificationServices _notif = NotificationServices();
//   //=========================== State ===========================
//   final formKey = GlobalKey<FormState>();
//   final firstNameController = TextEditingController();
//   final lastNameController = TextEditingController();
//   final emailNameController = TextEditingController();
//   final phoneNumberController = TextEditingController();
//   final passwardNameController = TextEditingController();

//   String? password = '';
//   String strengthText = '';
//   String? countryCode = "+1";

//   String? _fcmToken;

//   //=========================== Lifecycle ===========================
//   @override
//   void initState() {
//     super.initState();
//     _initFcm();
//   }

//   Future<void> _initFcm() async {
//     try {
//       // iOS: request permission first
//       if (Platform.isIOS) {
//         final settings = await FirebaseMessaging.instance.requestPermission(
//           alert: true,
//           badge: true,
//           sound: true,
//           criticalAlert: false,
//           provisional: false,
//           announcement: false,
//         );
//         debugPrint('[FCM][iOS] Permission: ${settings.authorizationStatus}');
//       }

//       // Get token
//       final token = await FirebaseMessaging.instance.getToken();

//       if (Platform.isAndroid) {
//         debugPrint('[FCM][Android] Token: ${token ?? 'NULL'}');
//         if (token == null) {
//           debugPrint(
//               '[FCM][Android] Token is null (rare). Ensure Google Services JSON and setup are correct.');
//         }
//       } else if (Platform.isIOS) {
//         debugPrint('[FCM][iOS] Token: ${token ?? 'NULL'}');
//         if (token == null) {
//           debugPrint(
//               '[FCM][iOS] Token is null. If you are on the iOS Simulator, APNs is not supported, so FCM token will be null. Test on a real device.');
//         }
//       } else {
//         debugPrint('[FCM] Unsupported platform for this snippet.');
//       }

//       // Update state for your submit()
//       setState(() {
//         _fcmToken = token;
//       });

//       // Optional: print refreshed tokens as they rotate
//       FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
//         debugPrint('[FCM] onTokenRefresh: $newToken');
//         setState(() => _fcmToken = newToken);
//       });
//     } catch (e, st) {
//       debugPrint('[FCM] Error initializing FCM: $e\n$st');
//       setState(() => _fcmToken = null);
//     }
//   }

//   @override
//   void dispose() {
//     firstNameController.dispose();
//     lastNameController.dispose();
//     emailNameController.dispose();
//     phoneNumberController.dispose();
//     passwardNameController.dispose();
//     super.dispose();
//   }

//   //=========================== Helpers ===========================
//   String _strengthLabel(double s) {
//     if (s < 0.4) return 'Weak';
//     if (s < 0.7) return 'Medium';
//     return 'Strong';
//   }

//   double _strengthValue(String pwd) {
//     final hasUpper = RegExp(r'[A-Z]').hasMatch(pwd);
//     final hasSpecial = RegExp(r'[!@#\$&*~]').hasMatch(pwd);
//     final hasNumber = RegExp(r'[0-9]').hasMatch(pwd);
//     final isLong = pwd.length >= 8;

//     double v = 0.0;
//     if (isLong) v += 0.25;
//     if (hasUpper) v += 0.25;
//     if (hasSpecial) v += 0.25;
//     if (hasNumber) v += 0.25;
//     return v.clamp(0.0, 1.0);
//   }

//   void _submit() {
//     FocusScope.of(context).unfocus();

//     if (!formKey.currentState!.validate()) return;

//     SessionController().email = emailNameController.text;

//     context.read<RegistrationBloc>().add(
//           UserRegistrationEvent(
//             firstName: firstNameController.text,
//             lastName: lastNameController.text,
//             phone: "$countryCode${phoneNumberController.text}",
//             email: emailNameController.text.trim(),
//             password: passwardNameController.text.trim(),
//             accountType: "STR",
//             fcmToken: _fcmToken ?? "",
//           ),
//         );
//   }

//   //=========================== UI ===========================
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<RegistrationBloc, RegistrationState>(
//       listener: (context, state) {
//         if (state is RegistrationFailuirState) {
//           showMessageDialog(context, state.message, isError: true);
//         } else if (state is RegistrationSuccessState) {
//           if (state.registrationEntity.code == 200 &&
//               state.registrationEntity.status == true) {
//             SessionController().otpId = state.registrationEntity.otpId;
//             SessionController().accountId = state.registrationEntity.accountId;
//             context.pushNamed(Routes.otpVerification.name);
//           }
//         }
//       },
//       builder: (context, state) {
//         final isButtonLoading = state is RegistrationLoadingState;

//         return BaseLayout(
//           isSingleChildScrollView: true,
//           hasAppBar: true,
//           onBackPress: () {
//             context.goNamed(Routes.home.name);
//           },
//           child: Center(
//             child: Padding(
//               padding: AppSpacing.paddingV40,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Image.asset(AppImages.appIdentity, width: 150, height: 40),
//                   AppSpacing.height20,
//                   Text(AppLabelMobile.register, style: AppTextStyle.titleLarge),
//                   AppSpacing.height10,
//                   Text(AppLabelMobile.createAccount,
//                       style: AppTextStyle.titleLarge25),
//                   AppSpacing.height20,

//                   //=========================== Form Card ===========================
//                   Padding(
//                     padding: AppSpacing.paddingH20V20,
//                     child: Container(
//                       width: double.infinity,
//                       decoration: customContainerDecoration(borderRadius: 12),
//                       child: Padding(
//                         padding: AppSpacing.paddingH20V20,
//                         child: Form(
//                           key: formKey,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(AppLabelMobile.firstName,
//                                   style: AppTextStyle.bodySmall),
//                               AppSpacing.height10,
//                               CustomTextField(
//                                 hintText: AppLabelMobile.enterFirstName,
//                                 controller: firstNameController,
//                                 validator:
//                                     ValidationHelpers().emptyStringValidator,
//                               ),
//                               AppSpacing.height20,

//                               Text(AppLabelMobile.lastName,
//                                   style: AppTextStyle.bodySmall),
//                               AppSpacing.height10,
//                               CustomTextField(
//                                 hintText: AppLabelMobile.enterLastName,
//                                 controller: lastNameController,
//                                 validator:
//                                     ValidationHelpers().emptyStringValidator,
//                               ),
//                               AppSpacing.height20,

//                               Text(AppLabelMobile.contactEmail,
//                                   style: AppTextStyle.bodySmall),
//                               AppSpacing.height10,
//                               CustomTextField(
//                                 hintText: AppLabelMobile.enterRegEmail,
//                                 controller: emailNameController,
//                                 validator:
//                                     ValidationHelpers().emptyStringValidator,
//                                 keyboardType: TextInputType.emailAddress,
//                               ),
//                               AppSpacing.height20,

//                               Text(AppLabelMobile.shopGarage,
//                                   style: AppTextStyle.bodySmall),
//                               AppSpacing.height10,
//                               Container(
//                                 decoration: boxDecorationWithColorAndRadius(
//                                   color: backgroundLight,
//                                   radius: BorderRadius.circular(6),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       flex: 1,
//                                       child: CustomCountryCodePicker(
//                                         onChanged: (val) {
//                                           setState(
//                                               () => countryCode = val.dialCode);
//                                         },
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 4,
//                                       child: CustomTextField(
//                                         hintText: "(00) (000) (0000)",
//                                         prefixText: "$countryCode",
//                                         keyboardType: TextInputType.phone,
//                                         controller: phoneNumberController,
//                                         validator: ValidationHelpers()
//                                             .emptyStringValidator,
//                                         inputFormatters: [
//                                           LengthLimitingTextInputFormatter(10),
//                                           FilteringTextInputFormatter
//                                               .digitsOnly,
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               AppSpacing.height20,

//                               Text(AppLabelMobile.enterPass,
//                                   style: AppTextStyle.bodySmall),
//                               AppSpacing.height10,
//                               CustomTextField(
//                                 isPassword: true,
//                                 controller: passwardNameController,
//                                 hintText: AppLabelMobile.enterYourPass,
//                                 validator:
//                                     ValidationHelpers().emptyStringValidator,
//                                 onChanged: (val) {
//                                   final v = _strengthValue(val);
//                                   setState(() {
//                                     password = val;
//                                     strengthText = _strengthLabel(v);
//                                   });
//                                 },
//                               ),
//                               AppSpacing.height20,

//                               Row(
//                                 children: [
//                                   Text(AppLabelMobile.passStregth,
//                                       style: AppTextStyle.bodySmall),
//                                   Text(
//                                     strengthText,
//                                     style: AppTextStyle.displayRegular.copyWith(
//                                       color: strengthText == 'Weak'
//                                           ? dangerColor
//                                           : strengthText == 'Strong'
//                                               ? successColor
//                                               : warningColor,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               AppSpacing.height10,

//                               PasswordStrengthIndicator(
//                                 password: password,
//                                 thickness: 1,
//                                 backgroundColor: backgroundLight,
//                                 radius: 2,
//                                 colors: const StrengthColors(
//                                   weak: dangerColor,
//                                   medium: warningColor,
//                                   strong: successColor,
//                                 ),
//                                 duration: const Duration(milliseconds: 300),
//                                 curve: Curves.easeOut,
//                                 // keep this pure; label handled above
//                                 strengthBuilder: _strengthValue,
//                                 style: StrengthBarStyle.dashed,
//                               ),
//                               AppSpacing.height20,

//                               const PasswordStrengthText(
//                                 normalText1: "Password should be",
//                                 boldText1: "8 to 15 characters",
//                                 normalText2:
//                                     " with at least one special character",
//                                 boldText2: "(*[@#%^&+=])",
//                                 normalText3:
//                                     ", one numeric, one small case and one upper case letter",
//                                 boldText3: "(i.e Abcd@123)",
//                               ),
//                               AppSpacing.height20,

//                               PasswordStrengthText(
//                                 normalText1: AppLabelMobile.bySigningUpYouHave,
//                                 boldText1: AppLabelMobile.termsAndConditions,
//                                 normalText2: " and ",
//                                 boldText2:
//                                     AppLabelMobile.dataProcessingAgreement,
//                                 normalText3: "",
//                                 boldText3: "",
//                                 boldTextStyle: AppTextStyle.titleSmall,
//                               ),
//                               AppSpacing.height20,

//                               //=========================== Actions ===========================
//                               Center(
//                                 child: CustomButton(
//                                   width: double.infinity,
//                                   text: AppLabelMobile.register,
//                                   isLoading: isButtonLoading,
//                                   borderRadius: 12,
//                                   textStyle: AppTextStyle.labelMedium,
//                                   // optional: disable until FCM ready

//                                   onPressed: _submit,
//                                 ),
//                               ),
//                               AppSpacing.height20,
//                               Center(
//                                 child: CustomButton(
//                                   width: double.infinity,
//                                   text: AppLabelMobile.cancel,
//                                   backgroundColor: white,
//                                   borderRadius: 12,
//                                   textStyle: AppTextStyle.labelMediumGreen,
//                                   onPressed: () => context.pop(),
//                                 ),
//                               ),
//                               AppSpacing.height20,

//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceAround,
//                                 children: [
//                                   Text(AppLabelMobile.alreadyHaveAccount,
//                                       style: AppTextStyle.bodySmall),
//                                   TextButton(
//                                     onPressed: () {
//                                       context.goNamed(Routes.login.name);
//                                     },
//                                     child: Text(AppLabelMobile.login,
//                                         style: AppTextStyle.titleSmall),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

//=========================== Registration Page (Mobile) ===========================
// ignore_for_file: unused_field

import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:password_strength_indicator/password_strength_indicator.dart';
import 'package:picksapart/core/services/notification_service.dart';

import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/passward_strength_ins.dart';
import 'package:picksapart/core/widgets/common/country_picker.dart';
import 'package:picksapart/features/common/registration/presentation/bloc/registration_bloc.dart';

class MobileRegistrationPage extends StatefulWidget {
  const MobileRegistrationPage({super.key});

  @override
  State<MobileRegistrationPage> createState() => _MobileRegistrationPageState();
}

class _MobileRegistrationPageState extends State<MobileRegistrationPage> {
  final NotificationServices _notif = NotificationServices();

  //=========================== State ===========================
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final passwardNameController = TextEditingController();

  String? password = '';
  String strengthText = '';
  String? countryCode = "+1";

  String? _fcmToken;
  StreamSubscription<String>? _fcmTokenSub;

  //=========================== Lifecycle ===========================
  @override
  void initState() {
    super.initState();
    _initFcm();
  }

  Future<void> _initFcm() async {
    try {
      // iOS: request permission first
      if (Platform.isIOS) {
        final settings = await FirebaseMessaging.instance.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          criticalAlert: false,
          provisional: false,
          announcement: false,
        );
        debugPrint('[FCM][iOS] Permission: ${settings.authorizationStatus}');
      }

      // Get token
      final token = await FirebaseMessaging.instance.getToken();

      if (!mounted) return;
      setState(() {
        _fcmToken = token;
      });

      // Listen for token refresh
      _fcmTokenSub?.cancel();
      _fcmTokenSub =
          FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
        debugPrint('[FCM] onTokenRefresh: $newToken');
        if (!mounted) return;
        setState(() => _fcmToken = newToken);
      });
    } catch (e, st) {
      debugPrint('[FCM] Error initializing FCM: $e\n$st');
      if (!mounted) return;
      setState(() => _fcmToken = null);
    }
  }

  @override
  void dispose() {
    _fcmTokenSub?.cancel();
    firstNameController.dispose();
    lastNameController.dispose();
    emailNameController.dispose();
    phoneNumberController.dispose();
    passwardNameController.dispose();
    super.dispose();
  }

  //=========================== Helpers ===========================
  String _strengthLabel(double s) {
    if (s < 0.4) return 'Weak';
    if (s < 0.7) return 'Medium';
    return 'Strong';
  }

  double _strengthValue(String pwd) {
    final hasUpper = RegExp(r'[A-Z]').hasMatch(pwd);
    final hasSpecial = RegExp(r'[!@#\$&*~]').hasMatch(pwd);
    final hasNumber = RegExp(r'[0-9]').hasMatch(pwd);
    final isLong = pwd.length >= 8;

    double v = 0.0;
    if (isLong) v += 0.25;
    if (hasUpper) v += 0.25;
    if (hasSpecial) v += 0.25;
    if (hasNumber) v += 0.25;
    return v.clamp(0.0, 1.0);
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    if (!(formKey.currentState?.validate() ?? false)) return;

    SessionController().email = emailNameController.text;

    context.read<RegistrationBloc>().add(
          UserRegistrationEvent(
            firstName: firstNameController.text,
            lastName: lastNameController.text,
            phone: "$countryCode${phoneNumberController.text}",
            email: emailNameController.text.trim(),
            password: passwardNameController.text.trim(),
            accountType: "STR",
            fcmToken: _fcmToken ?? "",
          ),
        );
  }

  //=========================== UI ===========================
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegistrationBloc, RegistrationState>(
      listener: (context, state) {
        if (!mounted) return;

        if (state is RegistrationFailuirState) {
          // schedule to avoid setState-during-build edge cases
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showMessageDialog(context, state.message, isError: true);
          });
        } else if (state is RegistrationSuccessState) {
          final ok = state.registrationEntity.code == 200 &&
              state.registrationEntity.status == true;

          if (ok) {
            SessionController().otpId = state.registrationEntity.otpId;
            SessionController().accountId = state.registrationEntity.accountId;
            context.pushNamed(Routes.otpVerification.name);
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              showMessageDialog(
                context,
                state.registrationEntity.message,
                isError: true,
              );
            });
          }
        }
      },
      builder: (context, state) {
        final isButtonLoading = state is RegistrationLoadingState;

        return BaseLayout(
          isSingleChildScrollView: true,
          hasAppBar: true,
          onBackPress: () {
            if (Navigator.canPop(context)) {
              context.pop();
            } else {
              context.goNamed(Routes.home.name);
            }
          },
          child: Center(
            child: Padding(
              padding: AppSpacing.paddingV40,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Safe asset usage to avoid release-time crashes if asset missing
                  Image.asset(
                    AppImages.appIdentity,
                    width: 150,
                    height: 40,
                    errorBuilder: (_, __, ___) =>
                        const SizedBox(width: 150, height: 40),
                  ),
                  AppSpacing.height20,
                  Text(AppLabelMobile.register, style: AppTextStyle.titleLarge),
                  AppSpacing.height10,
                  Text(AppLabelMobile.createAccount,
                      style: AppTextStyle.titleLarge25),
                  AppSpacing.height20,

                  //=========================== Form Card ===========================
                  Padding(
                    padding: AppSpacing.paddingH20V20,
                    child: Container(
                      width: double.infinity,
                      decoration: customContainerDecoration(borderRadius: 12),
                      child: Padding(
                        padding: AppSpacing.paddingH20V20,
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(AppLabelMobile.firstName,
                                  style: AppTextStyle.bodySmall),
                              AppSpacing.height10,
                              CustomTextField(
                                hintText: AppLabelMobile.enterFirstName,
                                controller: firstNameController,
                                validator:
                                    ValidationHelpers().emptyStringValidator,
                              ),
                              AppSpacing.height20,

                              Text(AppLabelMobile.lastName,
                                  style: AppTextStyle.bodySmall),
                              AppSpacing.height10,
                              CustomTextField(
                                hintText: AppLabelMobile.enterLastName,
                                controller: lastNameController,
                                validator:
                                    ValidationHelpers().emptyStringValidator,
                              ),
                              AppSpacing.height20,

                              Text(AppLabelMobile.contactEmail,
                                  style: AppTextStyle.bodySmall),
                              AppSpacing.height10,
                              CustomTextField(
                                hintText: AppLabelMobile.enterRegEmail,
                                controller: emailNameController,
                                validator:
                                    ValidationHelpers().emptyStringValidator,
                                keyboardType: TextInputType.emailAddress,
                              ),
                              AppSpacing.height20,

                              Text(AppLabelMobile.shopGarage,
                                  style: AppTextStyle.bodySmall),
                              AppSpacing.height10,
                              Container(
                                decoration: boxDecorationWithColorAndRadius(
                                  color: backgroundLight,
                                  radius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: CustomCountryCodePicker(
                                        onChanged: (val) {
                                          setState(
                                              () => countryCode = val.dialCode);
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      flex: 4,
                                      child: CustomTextField(
                                        hintText: "(00) (000) (0000)",
                                        prefixText: "$countryCode",
                                        keyboardType: TextInputType.phone,
                                        controller: phoneNumberController,
                                        validator: ValidationHelpers()
                                            .emptyStringValidator,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(10),
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AppSpacing.height20,

                              Text(AppLabelMobile.enterPass,
                                  style: AppTextStyle.bodySmall),
                              AppSpacing.height10,
                              CustomTextField(
                                isPassword: true,
                                controller: passwardNameController,
                                hintText: AppLabelMobile.enterYourPass,
                                validator:
                                    ValidationHelpers().emptyStringValidator,
                                onChanged: (val) {
                                  final v = _strengthValue(val);
                                  setState(() {
                                    password = val;
                                    strengthText = _strengthLabel(v);
                                  });
                                },
                              ),
                              AppSpacing.height20,

                              Row(
                                children: [
                                  Text(AppLabelMobile.passStregth,
                                      style: AppTextStyle.bodySmall),
                                  Text(
                                    strengthText,
                                    style: AppTextStyle.displayRegular.copyWith(
                                      color: strengthText == 'Weak'
                                          ? dangerColor
                                          : strengthText == 'Strong'
                                              ? successColor
                                              : warningColor,
                                    ),
                                  ),
                                ],
                              ),
                              AppSpacing.height10,

                              PasswordStrengthIndicator(
                                password: password ?? '',
                                thickness: 1,
                                backgroundColor: backgroundLight,
                                radius: 2,
                                colors: const StrengthColors(
                                  weak: dangerColor,
                                  medium: warningColor,
                                  strong: successColor,
                                ),
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeOut,
                                // keep this pure; label handled above
                                strengthBuilder: _strengthValue,
                                style: StrengthBarStyle.dashed,
                              ),
                              AppSpacing.height20,

                              const PasswordStrengthText(
                                normalText1: "Password should be",
                                boldText1: "8 to 15 characters",
                                normalText2:
                                    " with at least one special character",
                                boldText2: "(*[@#%^&+=])",
                                normalText3:
                                    ", one numeric, one small case and one upper case letter",
                                boldText3: "(i.e Abcd@123)",
                              ),
                              AppSpacing.height20,

                              PasswordStrengthText(
                                normalText1: AppLabelMobile.bySigningUpYouHave,
                                boldText1: AppLabelMobile.termsAndConditions,
                                normalText2: " and ",
                                boldText2:
                                    AppLabelMobile.dataProcessingAgreement,
                                normalText3: "",
                                boldText3: "",
                                boldTextStyle: AppTextStyle.titleSmall,
                              ),
                              AppSpacing.height20,

                              //=========================== Actions ===========================
                              Center(
                                child: CustomButton(
                                  width: double.infinity,
                                  text: AppLabelMobile.register,
                                  isLoading: isButtonLoading,
                                  borderRadius: 12,
                                  textStyle: AppTextStyle.labelMedium,
                                  onPressed: _submit,
                                ),
                              ),
                              AppSpacing.height20,
                              Center(
                                child: CustomButton(
                                  width: double.infinity,
                                  text: AppLabelMobile.cancel,
                                  backgroundColor: white,
                                  borderRadius: 12,
                                  textStyle: AppTextStyle.labelMediumGreen,
                                  onPressed: () => context.pop(),
                                ),
                              ),
                              AppSpacing.height20,

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(AppLabelMobile.alreadyHaveAccount,
                                      style: AppTextStyle.bodySmall),
                                  TextButton(
                                    onPressed: () {
                                      context.goNamed(Routes.login.name);
                                    },
                                    child: Text(AppLabelMobile.login,
                                        style: AppTextStyle.titleSmall),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
