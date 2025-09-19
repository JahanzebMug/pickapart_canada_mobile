// ignore_for_file: unused_local_variable

part of 'routes_imports.dart';

// final GlobalKey<NavigatorState> _rootNavigatorKey =
//     GlobalKey<NavigatorState>(debugLabel: 'root');

// class AppRoutes {
//   static final GoRouter router = GoRouter(
//     navigatorKey: _rootNavigatorKey,
//     initialLocation: Routes.mobileSplashScreen.path,
//     routerNeglect: true,
//     debugLogDiagnostics: kDebugMode,
//     // ✅ ADD THIS LINE BELOW
//     observers: [routeObserver],

//     errorBuilder: (ctx, stx) => const Center(
//       child: Text('Error Screen'),
//     ),
//     routes: <RouteBase>[
//       GoRoute(
//         path: Routes.mobileSplashScreen.path,
//         name: Routes.mobileSplashScreen.name,
//         builder: (_, __) => const SplashScreen(),
//       ),
//       GoRoute(
//         path: Routes.mobileOnBoardingScreen.path,
//         name: Routes.mobileOnBoardingScreen.name,
//         builder: (_, __) => const OnboardingScreen(),
//       ),
//       GoRoute(
//         path: Routes.home.path,
//         name: Routes.home.name,
//         builder: (_, __) => const HomePageMobile(),
//       ),
//       GoRoute(
//         path: Routes.helpCenter.path,
//         name: Routes.helpCenter.name,
//         builder: (_, __) => const HelpCenterTabs(),
//       ),

//       GoRoute(
//         path: Routes.aboutApp.path,
//         name: Routes.aboutApp.name,
//         builder: (_, __) => const AboutAppPage(),
//       ),
//       // GoRoute(
//       //   path: Routes.faqs.path,
//       //   name: Routes.faqs.name,
//       //   builder: (_, __) => const PlateformSpecificFaqsPage(),
//       // ),
//       GoRoute(
//         path: Routes.vinNumberBarcodeScan.path,
//         name: Routes.vinNumberBarcodeScan.name,
//         builder: (_, __) => const VinNumberBarCodeScan(),
//       ),
//       GoRoute(
//         path: Routes.login.path,
//         name: Routes.login.name,
//         builder: (_, __) => const LoginMobile(),
//       ),
//       GoRoute(
//         path: Routes.userRegistration.path,
//         name: Routes.userRegistration.name,
//         builder: (context, state) => const MobileRegistrationPage(),
//       ),
//       GoRoute(
//         path: Routes.otpVerification.path,
//         name: Routes.otpVerification.name,
//         builder: (context, state) => const MobileVerificationCodeScreen(),
//       ),
//       GoRoute(
//         path: Routes.resetPassward.path,
//         name: Routes.resetPassward.name,
//         builder: (context, state) => const PasswardResetModeMobile(),
//       ),

//       GoRoute(
//         path: Routes.garageProfileDetails.path,
//         name: Routes.garageProfileDetails.name,
//         builder: (context, state) => const GarageProfilesDetails(),
//       ),

//       GoRoute(
//         path: Routes.updateGarageProfileDetails.path,
//         name: Routes.updateGarageProfileDetails.name,
//         builder: (context, state) => const UpdateGarageProfile(),
//       ),

//       GoRoute(
//         path: Routes.userProfileMenu.path,
//         name: Routes.userProfileMenu.name,
//         builder: (context, state) => VendorNavigationMenu(),
//       ),
//       GoRoute(
//         path: Routes.updateNormalUserProfile.path,
//         name: Routes.updateNormalUserProfile.name,
//         builder: (context, state) => const UpdateNormalUserProfile(),
//       ),
//       GoRoute(
//         path: Routes.resetPasswardBy.path,
//         name: Routes.resetPasswardBy.name,
//         builder: (context, state) {
//           final passwardResetType = state.extra as String?;
//           return EmailPhoneResetPasswardMobile(
//             passwardResetType: passwardResetType ?? "",
//           );
//         },
//       ),
//       GoRoute(
//         path: Routes.userProfile.path,
//         name: Routes.userProfile.name,
//         builder: (context, state) => const UserProfileMobile(),
//       ),

//       GoRoute(
//         path: Routes.legalAndSupport.path,
//         name: Routes.legalAndSupport.name,
//         builder: (context, state) => const LegalAndSupport(),
//       ),

//       GoRoute(
//         path: Routes.userProfileSelectBussinessType.path,
//         name: Routes.userProfileSelectBussinessType.name,
//         builder: (context, state) => const ProfileUserSelectionPage(),
//       ),
//       GoRoute(
//         path: Routes.resetPasswardVerificationCode.path,
//         name: Routes.resetPasswardVerificationCode.name,
//         builder: (context, state) {
//           final passwardResetType = state.extra as String?;
//           return PasswardResetVerificationCodeMobile(
//             passwardResetType: passwardResetType,
//           );
//         },
//       ),
//       GoRoute(
//         path: Routes.setNewPassward.path,
//         name: Routes.setNewPassward.name,
//         builder: (context, state) {
//           final passwardResetType = state.extra as String?;
//           return SetNewPasswardMobile(
//             passwardResetType: passwardResetType,
//           );
//         },
//       ),

//       GoRoute(
//         path: Routes.userGeneralInformation.path,
//         name: Routes.userGeneralInformation.name,
//         builder: (context, state) {
//           return const UserGeneralInformation();
//         },
//       ),

//       GoRoute(
//         path: Routes.garageNotifications.path,
//         name: Routes.garageNotifications.name,
//         builder: (context, state) {
//           return const GarageNotifications();
//         },
//       ),

//       // Vendor routes
//       ...VendorRoutes.routes,
//     ],
//   );
// }

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

// ✅ Animation Wrapper
CustomTransitionPage buildFadePage<T>({
  required Widget child,
  required GoRouterState state,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}

class AppRoutes {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.mobileSplashScreen.path,
    routerNeglect: true,
    debugLogDiagnostics: kDebugMode,
    observers: [routeObserver],
    errorBuilder: (ctx, stx) => const Center(child: Text('Error Screen')),
    routes: <RouteBase>[
      GoRoute(
        path: Routes.mobileSplashScreen.path,
        name: Routes.mobileSplashScreen.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const SplashScreen(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.mobileOnBoardingScreen.path,
        name: Routes.mobileOnBoardingScreen.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const OnboardingScreen(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const HomePageMobile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.helpCenter.path,
        name: Routes.helpCenter.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const HelpCenterTabs(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.aboutApp.path,
        name: Routes.aboutApp.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const AboutAppPage(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.vinNumberBarcodeScan.path,
        name: Routes.vinNumberBarcodeScan.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const VinNumberBarCodeScan(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.login.path,
        name: Routes.login.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const LoginMobile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.userRegistration.path,
        name: Routes.userRegistration.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const MobileRegistrationPage(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.otpVerification.path,
        name: Routes.otpVerification.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const MobileVerificationCodeScreen(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.resetPassward.path,
        name: Routes.resetPassward.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const PasswardResetModeMobile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.garageProfileDetails.path,
        name: Routes.garageProfileDetails.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const GarageProfilesDetails(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.updateGarageProfileDetails.path,
        name: Routes.updateGarageProfileDetails.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const UpdateGarageProfile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.userProfileMenu.path,
        name: Routes.userProfileMenu.name,
        pageBuilder: (context, state) => buildFadePage(
          child: VendorNavigationMenu(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.updateNormalUserProfile.path,
        name: Routes.updateNormalUserProfile.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const UpdateNormalUserProfile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.resetPasswardBy.path,
        name: Routes.resetPasswardBy.name,
        pageBuilder: (context, state) {
          final type = state.extra as String?;
          return buildFadePage(
            child: EmailPhoneResetPasswardMobile(passwardResetType: type ?? ""),
            state: state,
          );
        },
      ),
      GoRoute(
        path: Routes.resetPasswardVerificationCode.path,
        name: Routes.resetPasswardVerificationCode.name,
        pageBuilder: (context, state) {
          final type = state.extra as String?;
          return buildFadePage(
            child: PasswardResetVerificationCodeMobile(passwardResetType: type),
            state: state,
          );
        },
      ),
      GoRoute(
        path: Routes.setNewPassward.path,
        name: Routes.setNewPassward.name,
        pageBuilder: (context, state) {
          final type = state.extra as String?;
          return buildFadePage(
            child: SetNewPasswardMobile(passwardResetType: type),
            state: state,
          );
        },
      ),
      GoRoute(
        path: Routes.userProfile.path,
        name: Routes.userProfile.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const UserProfileMobile(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.legalAndSupport.path,
        name: Routes.legalAndSupport.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const LegalAndSupport(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.userProfileSelectBussinessType.path,
        name: Routes.userProfileSelectBussinessType.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const ProfileUserSelectionPage(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.userGeneralInformation.path,
        name: Routes.userGeneralInformation.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const UserGeneralInformation(),
          state: state,
        ),
      ),
      GoRoute(
        path: Routes.garageNotifications.path,
        name: Routes.garageNotifications.name,
        pageBuilder: (context, state) => buildFadePage(
          child: const GarageNotifications(),
          state: state,
        ),
      ),

      // ✅ Vendor-specific routes
      ...VendorRoutes.routes,
    ],
  );
}
