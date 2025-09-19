// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scheduleNavigation();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Precache to avoid first-frame decode jank
    precacheImage(const AssetImage(AppImages.appIdentity), context);
  }

  void _scheduleNavigation() {
    // Keep your 3s delay; guard context afterwards
    _timer = Timer(const Duration(seconds: 3), () {
      final box = MainBoxMixin.mainBox; // read once
      final isVisitOnboard =
          (box?.get(MainBoxKeys.isVisitOnbooarding.name) as bool?) ?? false;
      final isLogin = (box?.get(MainBoxKeys.isLogin.name) as bool?) ?? false;
      final accountType = (box?.get(MainBoxKeys.type.name) as String?) ?? "";

      final firstName = (box?.get(MainBoxKeys.firsName.name) as String?) ?? "";
      final lastName = (box?.get(MainBoxKeys.lastName.name) as String?) ?? "";
      final email = (box?.get(MainBoxKeys.email.name) as String?) ?? "";
      final phone = (box?.get(MainBoxKeys.userPhone.name) as String?) ?? "";
      final profileImage =
          (box?.get(MainBoxKeys.normalUserProfileImage.name) as String?) ?? "";

      VendorSessionController().vandorId =
          (box?.get(MainBoxKeys.vendorId.name) as String?) ?? "";

      // prime session data
      SessionController().setNormalUserData(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        profileImage: profileImage,
      );

      if (!mounted) return;

      // Clear, readable routing rules
      if (isVisitOnboard == true) {
        if (accountType == AccountTypes.vendor && isLogin == true) {
          context.goNamed(Routes.vendorDashboardMain.name);
        } else {
          // str, garage, or empty -> send to home
          context.goNamed(Routes.home.name);
        }
      } else {
        context.goNamed(Routes.mobileOnBoardingScreen.name);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Minimal widget tree for faster build
    return const Scaffold(
      body: ColoredBox(
        color: mintGreen,
        child: Center(
          child: Padding(
            padding: AppSpacing.paddingH20,
            child: _Logo(),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.appIdentity,
      height: 200,
      width: 200,
      filterQuality: FilterQuality.low, // small perf win
    );
  }
}
