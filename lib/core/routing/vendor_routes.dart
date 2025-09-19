import 'package:go_router/go_router.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/routing/routes_imports.dart';
import 'package:picksapart/features/vendor/subscription_plan/presesntation/pages/subscription_main_tab_page.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/all_vendor_profiles.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/check_profile_verification_section.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/update_vendor_profile.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/vendor_profile_details.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/vendor_profiles_states.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/add_parts/add_new_part_main.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/all_parts/app_listedparts_dashboard.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/overview/vendor_dashboard.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/overview/vendor_notifications.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/presentation/pages/shared/parts_update.dart';

// class VendorRoutes {
//   static List<GoRoute> get routes => [
//         GoRoute(
//           path: Routes.vendorDashboardMain.path,
//           name: Routes.vendorDashboardMain.name,
//           builder: (context, state) {
//             return const VendorDashboardMobile();
//           },
//         ),
//         GoRoute(
//           path: Routes.vendorProfileDetails.path,
//           name: Routes.vendorProfileDetails.name,
//           builder: (context, state) {
//             return const VendorProfileDetailsMob();
//           },
//         ),
//         GoRoute(
//           path: Routes.addPartsMain.path,
//           name: Routes.addPartsMain.name,
//           builder: (context, state) {
//             return const AddNewPartMainPage();
//           },
//         ),
//         GoRoute(
//           path: Routes.checkProfileVerificationSection.path,
//           name: Routes.checkProfileVerificationSection.name,
//           builder: (context, state) {
//             return const CheckProfileVerificationSection();
//           },
//         ),
//         GoRoute(
//           path: Routes.allVendorProfiles.path,
//           name: Routes.allVendorProfiles.name,
//           builder: (context, state) {
//             return const AllVendorProfiles();
//           },
//         ),
//         GoRoute(
//           path: Routes.vendorProfileStates.path,
//           name: Routes.vendorProfileStates.name,
//           builder: (context, state) {
//             return const VendorProfileStates();
//           },
//         ),
//         GoRoute(
//           path: Routes.updateVendorProfile.path,
//           name: Routes.updateVendorProfile.name,
//           builder: (context, state) {
//             return const UpdateVendorProfileMob();
//           },
//         ),
//         GoRoute(
//           path: Routes.vendorNotification.path,
//           name: Routes.vendorNotification.name,
//           builder: (context, state) {
//             return const VendorNotification();
//           },
//         ),
//         GoRoute(
//           path: Routes.allPartsDashboard.path,
//           name: Routes.allPartsDashboard.name,
//           builder: (context, state) {
//             return const ListedPartsDashboardMobile();
//           },
//         ),
//         GoRoute(
//           path: Routes.subscriptionMainPage.path,
//           name: Routes.subscriptionMainPage.name,
//           builder: (context, state) {
//             return const SubscriptionMainTabPage();
//           },
//         ),
//       ];
// }

class VendorRoutes {
  static List<GoRoute> get routes => [
        GoRoute(
          path: Routes.vendorDashboardMain.path,
          name: Routes.vendorDashboardMain.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const VendorDashboardMobile(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.vendorProfileDetails.path,
          name: Routes.vendorProfileDetails.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const VendorProfileDetailsMob(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.addPartsMain.path,
          name: Routes.addPartsMain.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const AddNewPartMainPage(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.checkProfileVerificationSection.path,
          name: Routes.checkProfileVerificationSection.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const CheckProfileVerificationSection(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.allVendorProfiles.path,
          name: Routes.allVendorProfiles.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const AllVendorProfiles(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.vendorProfileStates.path,
          name: Routes.vendorProfileStates.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const VendorProfileStates(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.updateVendorProfile.path,
          name: Routes.updateVendorProfile.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const UpdateVendorProfileMob(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.vendorNotification.path,
          name: Routes.vendorNotification.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const VendorNotification(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.allPartsDashboard.path,
          name: Routes.allPartsDashboard.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const ListedPartsDashboardMobile(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.subscriptionMainPage.path,
          name: Routes.subscriptionMainPage.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const SubscriptionMainTabPage(),
            state: state,
          ),
        ),
        GoRoute(
          path: Routes.partsUpdate.path,
          name: Routes.partsUpdate.name,
          pageBuilder: (context, state) => buildFadePage(
            child: const UpdatePartsScreen(),
            state: state,
          ),
        ),
      ];
}
