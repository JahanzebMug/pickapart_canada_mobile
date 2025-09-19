// ignore_for_file: use_build_context_synchronously, must_be_immutable, empty_catches

// =========================== IMPORTS ===========================
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/services/hive/vendor_parts_overview_data_caching.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/vehicle_parts_subparts_local_datasource.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/get_inventory_local_datasource.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/datasource/local_data_source/make_model_local_datasource.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/bloc/vendor_account_bloc.dart';

// =========================== WIDGET: VendorNavigationMenu ===========================
class VendorNavigationMenu extends StatelessWidget {
  VendorNavigationMenu({super.key});

  // =========================== SERVICE LOCATOR ===========================
  final serviceLocator = GetIt.instance;

  // =========================== HELPER: Business Profile Image ===========================
  String? getBusinessProfileImage(List<VendorProfileFileEntity> files) {
    for (var file in files) {
      if (file.fileName.startsWith("${FileNameConvention.bProfile}_") &&
          file.filePath.isNotEmpty) {
        return file.filePath;
      }
    }
    return null;
  }

  // =========================== FEATURE: Vendor Logout ===========================
  Future<void> performVendorLogout(BuildContext context) async {
    try {
      if (serviceLocator.isRegistered<VendorPartsOverviewDataCache>()) {
        await serviceLocator<VendorPartsOverviewDataCache>().clear();
      }

      final futures = <Future<void>>[];

      if (serviceLocator
          .isRegistered<VendorInventoryCategoryLocalDataSource>()) {
        futures.add(
            serviceLocator<VendorInventoryCategoryLocalDataSource>().clear());
      } else {
        futures.add(
          serviceLocator
              .getAsync<VendorInventoryCategoryLocalDataSource>()
              .then((ds) => ds.clear()),
        );
      }

      if (serviceLocator.isRegistered<VehiclePartsLocalDataSource>()) {
        futures.add(serviceLocator<VehiclePartsLocalDataSource>().clear());
      } else {
        futures.add(
          serviceLocator
              .getAsync<VehiclePartsLocalDataSource>()
              .then((ds) => ds.clear()),
        );
      }

      if (serviceLocator
          .isRegistered<VendorVehicleMakeModelLocalDataSource>()) {
        futures.add(
            serviceLocator<VendorVehicleMakeModelLocalDataSource>().clear());
      } else {
        futures.add(
          serviceLocator
              .getAsync<VendorVehicleMakeModelLocalDataSource>()
              .then((ds) => ds.clear()),
        );
      }

      await Future.wait(futures);

      await MainBoxMixin().logoutBox();
      VendorSessionController().reset();
    } catch (_) {}

    if (context.mounted) {
      context.goNamed(Routes.login.name, extra: {'clearStack': true});
    }
  }

  // =========================== FEATURE UI: Top Profile Section ===========================
  Widget buildTopProfileSection(
      VendorProfileEntity? profile, bool isLoading, BuildContext context) {
    if (isLoading) {
      return Row(
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          AppSpacing.width20,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(height: 12, width: 120, color: Colors.white),
                ),
                AppSpacing.height8,
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(height: 10, width: 160, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      );
    }

    final img = getBusinessProfileImage(profile?.files ?? []);

    return Row(
      children: [
        img != null
            ? Container(
                decoration: customContainerDecoration(
                  borderRadius: 6,
                  borderColor: primaryColor,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    imageUrl: img,
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => const SizedBox(
                      height: 30,
                      width: 30,
                      child: Center(
                        child: SpinKitFadingCircle(color: primaryColor),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Image.asset(
                        AppImages.defaultImage,
                        height: 40,
                        width: 40),
                  ),
                ),
              )
            : Image.asset(AppImages.defaultImage, height: 40, width: 40),
        AppSpacing.width20,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile?.businessName ?? "Unnamed",
                style: AppTextStyle.labelSmall.copyWith(color: blackTextColor),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              AppSpacing.height4,
              Text(
                profile?.officialEmail ?? '',
                style: AppTextStyle.labelSmall.copyWith(
                  color: blackTextColor,
                  fontWeight: FontWeight.w100,
                  fontSize: 11,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================== BUILD: Layout & Navigation ===========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BaseLayout(
        isSingleChildScrollView: true,
        firstFlex: 2,
        secondFlex: 3,
        topColor: mintGreen,
        bottomColor: mintGreen,
        child: Container(
          margin: AppSpacing.paddingH10V20,
          width: double.infinity,
          decoration: customContainerDecoration(
            borderColor: primaryColor,
            borderRadius: 12,
          ),
          child: Padding(
            padding: AppSpacing.paddingH20V8,
            // =========================== FEATURE: BlocConsumer (Side-effects in listener) ===========================
            child: BlocConsumer<VendorAccountBloc, VendorAccountState>(
              listener: (context, state) {
                if (state is GetVendorProfilesSuccess) {
                  final profiles = state.vendorProfileResponseEntity.data;
                  if (profiles.isNotEmpty) {
                    final mainProfile = profiles.first;
                    final bProfileImage =
                        getBusinessProfileImage(mainProfile.files);

                    VendorSessionController().setActiveUserInfo(
                      name: mainProfile.businessName ?? "",
                      image: bProfileImage,
                    );
                    VendorSessionController().vandorId = mainProfile.vendId;
                  }
                }

                if (state is GetVendorProfilesFailure) {
                  showMessageDialog(context, state.error, isError: true);
                }
              },
              builder: (context, state) {
                VendorProfileEntity? mainProfile;
                List<VendorProfileEntity> remainingProfiles = [];
                final bool isLoading = state is GetVendorProfilesLoading;

                if (state is GetVendorProfilesSuccess) {
                  final profiles = state.vendorProfileResponseEntity.data;
                  if (profiles.isNotEmpty) {
                    mainProfile = profiles.first;
                    remainingProfiles =
                        profiles.length > 1 ? profiles.sublist(1) : [];
                  }
                }

                final bool isApproved = (() {
                  final latestState =
                      (mainProfile?.vendorState.isNotEmpty ?? false)
                          ? mainProfile!.vendorState.last
                          : null;
                  return latestState?.stateName == VendorProfileStatus.approved;
                })();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // =========================== FEATURE: Back Row ===========================
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (state is GetProfilesByIdLoading) {
                              showMessageDialog(
                                  context, "Wait Profile is Loading",
                                  isWarning: true);
                            } else {
                              if (Navigator.canPop(context)) {
                                Navigator.pop(context);
                              } else {
                                context
                                    .goNamed(Routes.vendorDashboardMain.name);
                              }
                            }
                          },
                          icon: Image.asset(
                            AppImages.singleBackBtn,
                            height: 20,
                            width: 20,
                            color: blackTextColor,
                          ),
                        ),
                        Text("Back",
                            style: AppTextStyle.labelSmall
                                .copyWith(color: blackTextColor)),
                      ],
                    ),

                    AppSpacing.height20,

                    // =========================== FEATURE: Title ===========================
                    Center(
                      child: Text("Business Account",
                          style: AppTextStyle.labelSmall
                              .copyWith(color: blackTextColor)),
                    ),

                    AppSpacing.height20,

                    // =========================== FEATURE: Profile Header ===========================
                    buildTopProfileSection(mainProfile, isLoading, context),

                    AppSpacing.height20,
                    const Divider(color: appTheme),
                    AppSpacing.height20,

                    // =========================== FEATURE: Dashboard Tile ===========================
                    if (isApproved)
                      ListTile(
                        onTap: () =>
                            context.pushNamed(Routes.vendorDashboardMain.name),
                        tileColor: customCreamColor,
                        contentPadding: AppSpacing.paddingH20,
                        leading:
                            Image.asset(AppImages.dashboardIcon, height: 30),
                        title:
                            Text("Dashboard", style: AppTextStyle.displaySmall),
                      ),
                    if (isApproved) Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: General Information ===========================
                    ListTile(
                      onTap: () =>
                          context.pushNamed(Routes.userGeneralInformation.name),
                      tileColor: customCreamColor,
                      contentPadding: AppSpacing.paddingH20,
                      leading: Image.asset(AppImages.createProfile, height: 30),
                      title: Text(" General Information",
                          style: AppTextStyle.displaySmall),
                    ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Business Information ===========================
                    ListTile(
                      onTap: () =>
                          context.pushNamed(Routes.allVendorProfiles.name),
                      tileColor: customCreamColor,
                      contentPadding: AppSpacing.paddingH10,
                      leading:
                          Image.asset(AppImages.subscriptionPlane, height: 45),
                      title: Text("Bussiness Information",
                          style: AppTextStyle.displaySmall),
                    ),

                    if (isApproved) Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Part Listing ===========================
                    if (isApproved)
                      Theme(
                        data: Theme.of(context)
                            .copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          leading: Image.asset(AppImages.partListingssVen,
                              height: 45),
                          title: Text("Part Listing",
                              style: AppTextStyle.displaySmall),
                          tilePadding: AppSpacing.paddingH10,
                          childrenPadding: const EdgeInsets.only(left: 60),
                          children: [
                            ListTile(
                              onTap: () => context
                                  .pushNamed(Routes.allPartsDashboard.name),
                              title: Text("All Part",
                                  style: AppTextStyle.displaySmall),
                              dense: true,
                            ),
                            ListTile(
                              onTap: () =>
                                  context.pushNamed(Routes.addPartsMain.name),
                              title: Text("Add New Part",
                                  style: AppTextStyle.displaySmall),
                              dense: true,
                            ),
                          ],
                        ),
                      ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Accounts Management ===========================
                    ListTile(
                      onTap: () => context.pushNamed(
                          Routes.checkProfileVerificationSection.name),
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.accountManag, height: 30),
                      title: Text("Accounts Management",
                          style: AppTextStyle.displaySmall),
                    ),
                    if (isApproved) Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Subscription Plan ===========================
                    if (isApproved)
                      ListTile(
                        onTap: () =>
                            context.pushNamed(Routes.subscriptionMainPage.name),
                        contentPadding: AppSpacing.paddingH12,
                        leading:
                            Image.asset(AppImages.subsCription, height: 30),
                        title: Text("Subscription Plan",
                            style: AppTextStyle.displaySmall),
                      ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Settings & Security ===========================
                    ListTile(
                      onTap: () => context.pushNamed(Routes.resetPassward.name),
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.settings, height: 40),
                      title: Text("Setting & Security",
                          style: AppTextStyle.displaySmall),
                    ),
                    if (isApproved) Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Notifications ===========================
                    if (isApproved)
                      ListTile(
                        onTap: () =>
                            context.pushNamed(Routes.vendorNotification.name),
                        contentPadding: AppSpacing.paddingH12,
                        leading:
                            Image.asset(AppImages.notifications, height: 40),
                        title: Text(AppLabelMobile.notifications,
                            style: AppTextStyle.displaySmall),
                      ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Legal & Support ===========================
                    ListTile(
                      onTap: () =>
                          context.pushNamed(Routes.legalAndSupport.name),
                      contentPadding: AppSpacing.paddingH12,
                      leading:
                          Image.asset(AppImages.legalAndsupport, height: 30),
                      title: Text("Legal & Support",
                          style: AppTextStyle.displaySmall),
                    ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: About App ===========================
                    ListTile(
                      onTap: () => context.pushNamed(Routes.aboutApp.name),
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.aboutApp, height: 30),
                      title:
                          Text("About App", style: AppTextStyle.displaySmall),
                    ),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Logout ===========================
                    ListTile(
                      onTap: () async {
                        await performVendorLogout(context);
                      },
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.logout, height: 40),
                      title: Text(AppLabelMobile.logOut,
                          style: AppTextStyle.displaySmall),
                    ),

                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: Account Deletion Flow ===========================
                    ListTile(
                      onTap: () {
                        final rootContext = context;
                        showDialog(
                          context: rootContext,
                          builder: (dialogContext) {
                            return AlertDialog(
                              surfaceTintColor: white,
                              backgroundColor: white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              title: const Row(
                                children: [
                                  Icon(Icons.warning_amber_rounded,
                                      color: primaryColor, size: 28),
                                  SizedBox(width: 8),
                                  Text("Delete Account"),
                                ],
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Are you sure you want to delete your account?",
                                    style: AppTextStyle.bodyLargeBlack500,
                                  ),
                                  AppSpacing.height20,
                                  Row(
                                    children: [
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: mintGreen,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                          Future.delayed(
                                              const Duration(milliseconds: 200),
                                              () {
                                            showDialog(
                                              context: rootContext,
                                              builder: (_) {
                                                return AlertDialog(
                                                  surfaceTintColor: white,
                                                  backgroundColor: white,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  title: const Text(
                                                      "Request Submitted"),
                                                  content: Text(
                                                    "Thank you. Your request to delete your account has been submitted to our support team. Please allow up to 48 hours for processing.",
                                                    style:
                                                        AppTextStyle.bodySmall,
                                                  ),
                                                  actions: [
                                                    ElevatedButton(
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        backgroundColor:
                                                            primaryColor,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Navigator.pop(
                                                            rootContext);
                                                      },
                                                      child: const Text("OK",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          });
                                        },
                                        child: const Text("Yes",
                                            style:
                                                TextStyle(color: Colors.white)),
                                      ),
                                      const Spacer(),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                        },
                                        child: const Text("No",
                                            style:
                                                TextStyle(color: Colors.white)),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );
                          },
                        );
                      },
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.delete, height: 25),
                      title: Text("Delete Account",
                          style: AppTextStyle.displaySmall),
                    ),

                    AppSpacing.height10,

                    // =========================== FEATURE: More Accounts Header ===========================
                    Text("More Accounts", style: AppTextStyle.displaySmall),
                    Divider(color: appTheme.withOpacity(0.2)),

                    // =========================== FEATURE: More Accounts List ===========================
                    if ((remainingProfiles).isNotEmpty)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: remainingProfiles.length,
                        itemBuilder: (context, index) {
                          final profile = remainingProfiles[index];
                          final bProfileImage =
                              getBusinessProfileImage(profile.files);
                          return ListTile(
                            onTap: () {
                              VendorSessionController().vendorProfile = profile;
                              context.read<VendorAccountBloc>().add(
                                    GetVendorProfileEvent(
                                      accountId: profile.accId,
                                      vendorID: profile.vendId,
                                    ),
                                  );
                              VendorSessionController().setActiveUserInfo(
                                name: profile.businessName ?? "",
                                image: bProfileImage,
                              );
                            },
                            contentPadding: AppSpacing.paddingH12,
                            leading: bProfileImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.network(
                                      bProfileImage,
                                      height: 40,
                                      width: 40,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Image.asset(AppImages.defaultImage,
                                    height: 40, width: 40),
                            title: Text(profile.businessName ?? '',
                                style: AppTextStyle.displaySmall),
                            subtitle: Text(profile.officialEmail,
                                style: AppTextStyle.bodyMedium
                                    .copyWith(color: blackTextColor)),
                          );
                        },
                      ),

                    AppSpacing.height10,

                    // =========================== FEATURE: Create Business Account Button ===========================
                    CustomButton(
                      height: 50,
                      width: double.infinity,
                      text: "+ Create a Business Account",
                      borderColor: primaryColor,
                      backgroundColor: primaryColor,
                      borderRadius: 12,
                      textStyle:
                          AppTextStyle.labelMediumWhit17.copyWith(fontSize: 12),
                      onPressed: () {
                        context.pushNamed(
                            Routes.userProfileSelectBussinessType.name);
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
