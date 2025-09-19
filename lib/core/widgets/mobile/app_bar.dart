// // // ignore_for_file: must_be_immutable, avoid_print, library_private_types_in_public_api

// ignore_for_file: must_be_immutable, avoid_print

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/mobile/full_screen_drawer.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/features/common/user-profile/presentation/pages/mobile_navigation_page.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/bloc/vendor_account_bloc.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/vendor_navigation_menu.dart';

// ================== MAIN CUSTOM APP BAR ==================

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isHomePage;
  final bool isVendor;
  final bool isShowNormalUserName;

  final bool isSearchScreen;
  final Function onBackPressed;
  final Function? refreshUI;

  const CustomAppBar(
      {Key? key,
      required this.onBackPressed,
      this.isHomePage = false,
      this.isVendor = false,
      this.isShowNormalUserName = false,
      this.refreshUI,
      this.isSearchScreen = false})
      : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(85);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Card(
        color: mintGreen,
        surfaceTintColor: mintGreen,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        child: isVendor
            ? Center(
                child: VendorAppBarContent(
                  isHomePage: isHomePage,
                  onBackPressed: onBackPressed,
                  isShowNormalUserName: isShowNormalUserName,
                ),
              )
            : StrAppBarContent(
                isHomePage: isHomePage,
                onBackPressed: onBackPressed,
                refreshUI: refreshUI ?? () {},
                isSearchScreen: isSearchScreen,
              ),
      ),
    );
  }
}

// ================== VENDOR APP BAR CONTENT ==================

class VendorAppBarContent extends StatefulWidget {
  final bool isHomePage;
  final bool isShowNormalUserName;
  final Function onBackPressed;

  const VendorAppBarContent({
    Key? key,
    required this.isHomePage,
    required this.onBackPressed,
    this.isShowNormalUserName = false,
  }) : super(key: key);

  @override
  State<VendorAppBarContent> createState() => _VendorAppBarContentState();
}

class _VendorAppBarContentState extends State<VendorAppBarContent> {
  late final VendorSessionController _vendorController;
  late final StreamSubscription _hiveSubscription;
  String firstName = '';
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _vendorController = VendorSessionController();
    _loadSession();
    _watchHiveBox();
  }

  // ================== LOAD SESSION FROM HIVE ==================
  void _loadSession() {
    final box = MainBoxMixin.mainBox;
    if (box != null) {
      isLoggedIn = box.get(MainBoxKeys.isLogin.name) ?? false;
      firstName = box.get(MainBoxKeys.firsName.name) ?? '';
    }
  }

  // ================== WATCH HIVE CHANGES ==================
  void _watchHiveBox() {
    final box = MainBoxMixin.mainBox;
    if (box != null) {
      _hiveSubscription = box.watch().listen((event) {
        if (!mounted) return;
        if ([MainBoxKeys.firsName.name, MainBoxKeys.isLogin.name]
            .contains(event.key)) {
          _loadSession();
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    _hiveSubscription.cancel();
    super.dispose();
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    if (!isLoggedIn || !widget.isHomePage) return const SizedBox.shrink();
    final accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? '';

    return Padding(
      padding: AppSpacing.paddingH20,
      child: Row(
        children: [
          _buildAvatar(_vendorController.vendorActiveProfileImageNotifier,
              widget.onBackPressed),
          AppSpacing.width10,
          _buildGreeting(
              context, _vendorController.vendorNameNotifier, firstName),
          const Spacer(),
          // Stack(
          //   clipBehavior: Clip.none,
          //   children: [
          //     IconButton(
          //       onPressed: () {},
          //       icon: const Icon(
          //         Icons.notifications_active,
          //         color: primaryColor,
          //       ),
          //     ),
          //     Positioned(
          //       right: 6,
          //       top: 6,
          //       child: Container(
          //         padding: const EdgeInsets.all(4),
          //         decoration: const BoxDecoration(
          //           color: Colors.red,
          //           shape: BoxShape.circle,
          //         ),
          //         constraints: const BoxConstraints(
          //           minWidth: 18,
          //           minHeight: 18,
          //         ),
          //         child: const Text(
          //           "3", // 👈 replace with dynamic count later
          //           style: TextStyle(
          //             color: Colors.white,
          //             fontSize: 11,
          //             fontWeight: FontWeight.bold,
          //           ),
          //           textAlign: TextAlign.center,
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
          IconButton(
            icon: const Icon(Icons.menu, color: primaryColor),
            onPressed: () {
              context.read<VendorAccountBloc>().add(
                    GetVendorProfileEvent(accountId: accId, vendorID: ""),
                  );
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => VendorNavigationMenu()));
            },
          ),
        ],
      ),
    );
  }
}

// ================== STR / NORMAL USER APP BAR CONTENT ==================

class StrAppBarContent extends StatefulWidget {
  final bool isHomePage;
  final Function onBackPressed;
  final Function refreshUI;
  final bool isSearchScreen;

  const StrAppBarContent(
      {Key? key,
      required this.isHomePage,
      required this.onBackPressed,
      required this.refreshUI,
      required this.isSearchScreen})
      : super(key: key);

  @override
  State<StrAppBarContent> createState() => _StrAppBarContentState();
}

class _StrAppBarContentState extends State<StrAppBarContent> {
  final SessionController _sessionController = SessionController();
  late final StreamSubscription _hiveSubscription;
  bool isLoggedIn = false;
  bool isRegistered = false;
  String firstName = '';
  String accType = '';
  String accId = '';

  @override
  void initState() {
    super.initState();
    _load();
    _watchHiveBox();
  }

  // ================== LOAD SESSION FROM HIVE ==================
  void _load() {
    final box = MainBoxMixin.mainBox;
    if (box != null) {
      isLoggedIn = box.get(MainBoxKeys.isLogin.name) ?? false;
      isRegistered = box.get(MainBoxKeys.isUserRegistered.name) ?? false;
      firstName = box.get(MainBoxKeys.firsName.name) ?? '';
      accType = box.get(MainBoxKeys.type.name) ?? '';
      accId = box.get(MainBoxKeys.accId.name) ?? '';
    }
  }

  // ================== WATCH HIVE CHANGES ==================
  void _watchHiveBox() {
    final box = MainBoxMixin.mainBox;
    if (box != null) {
      _hiveSubscription = box.watch().listen((event) {
        if (!mounted) return;
        if ([MainBoxKeys.firsName.name, MainBoxKeys.isLogin.name]
            .contains(event.key)) {
          _load();
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    _hiveSubscription.cancel();
    super.dispose();
  }

  // ================== NAVIGATE TO DRAWER ==================
  void _openDrawer() {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: true,
        pageBuilder: (_, __, ___) =>
            FullScreenDrawer(refreshUI: widget.refreshUI),
        transitionsBuilder: (_, animation, __, child) => SlideTransition(
          position: Tween(begin: const Offset(-1, 0), end: Offset.zero)
              .animate(animation),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!isLoggedIn && isRegistered && widget.isHomePage) {
      return _buildHomeRegisterContent(isSearchScreen: widget.isSearchScreen);
    }
    if (!isLoggedIn && widget.isHomePage) {
      return _buildHomepageNotLoggedInContent(
          isSearchScreen: widget.isSearchScreen);
    }
    if (!isLoggedIn && !widget.isHomePage) return _buildBackButtonOnly();
    if (isLoggedIn && widget.isHomePage) {
      return _buildHomeLoggedInContent(isSearchScreen: widget.isSearchScreen);
    }
    return _buildBackButtonOnly();
  }

  // ================== HOME PAGE - LOGGED IN USER ==================
  Widget _buildHomeLoggedInContent({bool? isSearchScreen}) {
    return Padding(
      padding: AppSpacing.paddingH10,
      child: Row(
        children: [
          isSearchScreen == true
              ? IconButton(
                  onPressed: () => widget.onBackPressed(),
                  icon: const Icon(Icons.arrow_back_ios, color: primaryColor))
              : const SizedBox(),
          isSearchScreen == true ? AppSpacing.width4 : AppSpacing.width2,
          _buildAvatar(
            accType == AccountTypes.str || accType.isEmpty
                ? _sessionController.normalUserProfileImageNotifier
                : _sessionController.garageActiveProfileImageNotifier,
            widget.onBackPressed,
          ),
          AppSpacing.width10,
          _buildGreeting(
              context, _sessionController.garageNameNotifier, firstName),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.menu, color: primaryColor),
            onPressed: () {
              if (accType != "STR") {
                context.read<UserProfileBloc>().add(
                      GetGarageProfileEvent(
                        accountId: accId,
                        garageId:
                            _sessionController.selectedGarageIdFOrNewProfile,
                      ),
                    );
              }
              isLoggedIn
                  ? Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MobileNavigationPage()))
                  : _openDrawer();
            },
          ),
        ],
      ),
    );
  }

  // ================== HOME PAGE - UNREGISTERED USER ==================
  Widget _buildHomepageNotLoggedInContent({bool? isSearchScreen}) {
    debugPrint("NOT LOGGED IN APP BAR RENDER");
    return Padding(
      padding: AppSpacing.paddingH10V10,
      child: Row(
        mainAxisAlignment: isSearchScreen == true
            ? MainAxisAlignment.start
            : MainAxisAlignment.spaceBetween,
        children: [
          isSearchScreen == true
              ? IconButton(
                  onPressed: () => widget.onBackPressed(),
                  icon: const Icon(Icons.arrow_back_ios, color: primaryColor))
              : const SizedBox(),
          isSearchScreen == true ? AppSpacing.width10 : AppSpacing.width2,
          Image.asset(AppImages.appIdentity, height: 40),
          isSearchScreen == true ? const Spacer() : const SizedBox(),
          IconButton(
              onPressed: _openDrawer,
              icon: const Icon(Icons.menu, color: primaryColor, size: 30)),
        ],
      ),
    );
  }

  // ================== HOME PAGE - REGISTERED BUT NOT LOGGED IN ==================
  Widget _buildHomeRegisterContent({bool? isSearchScreen}) {
    debugPrint("REGISTERED IN APP BAR RENDER");
    return Padding(
      padding: AppSpacing.paddingH20,
      child: Row(
        children: [
          isSearchScreen == true
              ? IconButton(
                  onPressed: () => widget.onBackPressed(),
                  icon: const Icon(Icons.arrow_back_ios, color: primaryColor))
              : const SizedBox(),
          _buildAvatar(_sessionController.garageActiveProfileImageNotifier,
              widget.onBackPressed),
          AppSpacing.width10,
          _buildGreeting(
              context, _sessionController.garageNameNotifier, firstName),
          const Spacer(),
          IconButton(
              onPressed: _openDrawer,
              icon: const Icon(Icons.menu, color: primaryColor)),
        ],
      ),
    );
  }

  // ================== NON-HOME PAGE - BACK BUTTON ONLY ==================
  Widget _buildBackButtonOnly() {
    return Padding(
      padding: AppSpacing.paddingH20,
      child: Row(
        children: [
          IconButton(
              onPressed: () => widget.onBackPressed(),
              icon: const Icon(Icons.arrow_back_ios, color: primaryColor)),
          const SizedBox(width: 10),
          Text("Back", style: AppTextStyle.titleMedium),
        ],
      ),
    );
  }
}

// ================== COMMON WIDGETS FOR AVATAR & GREETING ==================

Widget _buildAvatar(ValueNotifier<String> imageNotifier, Function onTap) {
  return GestureDetector(
    onTap: () => onTap(),
    child: Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: white,
          border: Border.all(color: primaryColor)),
      child: ValueListenableBuilder<String>(
        valueListenable: imageNotifier,
        builder: (_, imageUrl, __) {
          return imageUrl.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(300),
                  child: Image.network(imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Image.asset(AppImages.defaultImage)),
                )
              : Image.asset(AppImages.userImg);
        },
      ),
    ),
  );
}

Widget _buildGreeting(BuildContext context, ValueNotifier<String> nameNotifier,
    String fallbackName) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(_getGreetingText(),
          style:
              Theme.of(context).textTheme.titleSmall?.copyWith(color: white)),
      ValueListenableBuilder<String>(
        valueListenable: nameNotifier,
        builder: (_, name, __) {
          return Text(
            name.isNotEmpty ? name : fallbackName,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          );
        },
      ),
    ],
  );
}

String _getGreetingText() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Good Morning';
  if (hour < 17) return 'Good Afternoon';
  return 'Good Evening';
}
