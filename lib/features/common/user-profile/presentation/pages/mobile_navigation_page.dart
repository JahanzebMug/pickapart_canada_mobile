// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_inventory_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/get_make_model_local_data_source.dart';
import 'package:picksapart/features/common/home_page/parts/data/datasource/local_data_source/vehicle_parts_subparts_local_datasource.dart';
import 'package:shimmer/shimmer.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';

class MobileNavigationPage extends StatefulWidget {
  const MobileNavigationPage({super.key});

  @override
  State<MobileNavigationPage> createState() => _MobileNavigationPageState();
}

class _MobileNavigationPageState extends State<MobileNavigationPage> {
  // Cached values to avoid repeated box hits.
  late final String _accType =
      MainBoxMixin.mainBox?.get(MainBoxKeys.type.name) ?? "";
  late final String _accId =
      MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
  late final String? _firstName =
      MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name);
  late final String? _lastName =
      MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name);
  late final String _email =
      MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

  GarageEntity? _firstGarage;
  List<GarageEntity> _remainingGarages = const [];
  AccountEntity? _account;

  /// Extracts the business profile image from a garage files list.
  /// - Case-insensitive
  /// - Ignores empty paths
  String _profileImageFromGarage(GarageEntity g) {
    for (final f in g.files) {
      final name = (f.fileName).toLowerCase().trim();
      final path = (f.filePath).trim();
      if (name.startsWith("${FileNameConvention.bProfile}_".toLowerCase()) &&
          path.isNotEmpty) {
        return path;
      }
    }
    return "";
  }

  /// Reusable avatar with loader + fallback
  Widget _profileAvatar({required String imageUrl, double size = 40}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: imageUrl.isNotEmpty
          ? CachedNetworkImage(
              imageUrl: imageUrl,
              height: size,
              width: size,
              fit: BoxFit.cover,
              placeholder: (_, __) => SizedBox(
                height: size,
                width: size,
                child: const Center(
                  child: SpinKitCircle(color: primaryColor, size: 20),
                ),
              ),
              errorWidget: (_, __, ___) => Image.asset(
                AppImages.defaultImage,
                height: size,
                width: size,
                fit: BoxFit.cover,
              ),
            )
          : Image.asset(
              AppImages.defaultImage,
              height: size,
              width: size,
              fit: BoxFit.cover,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserProfileBloc, UserProfileState>(
      listener: (context, state) {
        if (state is GetGarageProfilesSuccess) {
          final garages = state.garageProfilesEntity.garages;
          _account = state.garageProfilesEntity.account;

          if (garages.isNotEmpty) {
            _firstGarage = garages.first;

            SessionController().notifications = _firstGarage!.notifications;
            _remainingGarages =
                garages.length > 1 ? garages.sublist(1) : const [];

            final profileImagePath = _profileImageFromGarage(_firstGarage!);

            SessionController().setActiveUserInfo(
              name: _firstGarage!.garageName,
              image: profileImagePath,
            );
          } else {
            _firstGarage = null;
            _remainingGarages = const [];
          }
          setState(() {});
        }
      },
      builder: (context, state) {
        final bool isLoading = state is GetGarageProfilesLoading;

        return Scaffold(
          body: BaseLayout(
            isSingleChildScrollView: true,
            firstFlex: 2,
            secondFlex: 3,
            topColor: mintGreen,
            bottomColor: white,
            child: Container(
              margin: AppSpacing.paddingH20V20,
              width: double.infinity,
              decoration: customContainerDecoration(
                borderColor: primaryColor,
                borderRadius: 12,
              ),
              child: Padding(
                padding: AppSpacing.paddingH20V8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back Button and Title
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Image.asset(
                            AppImages.singleBackBtn,
                            height: 20,
                            width: 20,
                            color: blackTextColor,
                          ),
                        ),
                        Text(
                          "Back",
                          style: AppTextStyle.labelSmall
                              .copyWith(color: blackTextColor),
                        ),
                      ],
                    ),
                    AppSpacing.height10,
                    Center(
                      child: Text(
                        "Profile Details",
                        style: AppTextStyle.titleMedium,
                      ),
                    ),

                    AppSpacing.height10,

                    // Top Profile Row
                    if (isLoading)
                      _buildTopShimmer()
                    else if (_firstGarage != null)
                      _buildProfileRow(_firstGarage!)
                    else
                      _buildDefaultProfile(_firstName, _lastName, _email),

                    AppSpacing.height10,
                    const Divider(color: appTheme),

                    _buildNavTile(
                      context,
                      icon: SvgPicture.asset(AppImages.register, height: 25),
                      label: AppLabelMobile.myProfile,
                      onTap: () {
                        if (_accType == AccountTypes.str || _accType.isEmpty) {
                          context.pushNamed(
                            Routes.updateNormalUserProfile.name,
                          );
                        } else {
                          if (isLoading) {
                            showMessageDialog(
                              context,
                              "Please wait, loading profile...",
                              isWarning: true,
                            );
                          } else {
                            SessionController().firstGarageProfile =
                                _firstGarage;
                            SessionController().accountProfile = _account;
                            context.pushNamed(
                              Routes.garageProfileDetails.name,
                            );
                          }
                        }
                      },
                    ),

                    _buildNavTile(
                      context,
                      icon: Image.asset(AppImages.settings, height: 30),
                      label: "Setting & Security",
                      onTap: () {
                        context.pushNamed(Routes.resetPassward.name);
                      },
                    ),

                    _buildNavTile(
                      context,
                      icon: Image.asset(AppImages.legalAndsupport, height: 25),
                      label: "Legal & Support",
                      onTap: () {
                        context.pushNamed(Routes.legalAndSupport.name);
                      },
                    ),

                    _buildNavTile(
                      context,
                      icon: Image.asset(AppImages.aboutApp, height: 20),
                      label: "About App",
                      onTap: () {
                        context.pushNamed(Routes.aboutApp.name);
                      },
                    ),

                    _buildNavTile(
                      context,
                      icon: Image.asset(AppImages.notifications, height: 30),
                      label: AppLabelMobile.notifications,
                      onTap: () {
                        context.pushNamed(Routes.garageNotifications.name);
                      },
                    ),

                    _buildNavTile(
                      context,
                      icon: Image.asset(AppImages.logout, height: 30),
                      label: AppLabelMobile.logOut,
                      onTap: () async {
                        // Clear local caches in parallel
                        await Future.wait([
                          serviceLocator<VehicleMakeModelLocalDataSource>()
                              .clear(),
                          serviceLocator<VehiclePartsLocalDataSource>().clear(),
                          serviceLocator<InventoryCategoryLocalDataSource>()
                              .clear(),
                        ]);

                        await MainBoxMixin().logoutBox();
                        context.goNamed(
                          Routes.login.name,
                          extra: {'clearStack': true},
                        );
                      },
                    ),

                    //  AppSpacing.height10,

                    // Account Deletion flow
                    ListTile(
                      onTap: () => _confirmAccountDeletion(context),
                      contentPadding: AppSpacing.paddingH12,
                      leading: Image.asset(AppImages.delete, height: 20),
                      title: Text(
                        "Delete Account",
                        style: AppTextStyle.displaySmall,
                      ),
                    ),

                    AppSpacing.height10,

                    // More Accounts
                    if (isLoading)
                      _buildMoreProfilesShimmer()
                    else if (_remainingGarages.isNotEmpty) ...[
                      Text("More Accounts", style: AppTextStyle.displaySmall),
                      Divider(color: appTheme.withOpacity(0.2)),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _remainingGarages.length,
                        itemBuilder: (context, index) {
                          final garage = _remainingGarages[index];
                          final img = _profileImageFromGarage(garage);

                          return ListTile(
                            onTap: () {
                              SessionController().setActiveUserInfo(
                                name: garage.garageName,
                                image: img,
                              );
                              context.read<UserProfileBloc>().add(
                                    GetGarageProfileEvent(
                                      accountId: _accId,
                                      garageId: garage.graId,
                                    ),
                                  );
                              SessionController()
                                  .selectedGarageIdFOrNewProfile = garage.graId;
                            },
                            contentPadding: AppSpacing.paddingH12,
                            leading: _profileAvatar(imageUrl: img),
                            title: Text(
                              garage.garageName,
                              style: AppTextStyle.displaySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              garage.garageEmail,
                              style: AppTextStyle.bodyMedium
                                  .copyWith(color: blackTextColor),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        },
                      ),
                    ],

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
                    AppSpacing.height20,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ———————————————————— Small UI builders ————————————————————

  Widget _buildProfileRow(GarageEntity garage) {
    final imagePath = _profileImageFromGarage(garage);

    return Row(
      children: [
        _profileAvatar(imageUrl: imagePath),
        AppSpacing.width20,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                garage.garageName,
                style: AppTextStyle.labelSmall12,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              AppSpacing.height2,
              Text(
                garage.garageEmail,
                style: AppTextStyle.labelSmall.copyWith(
                  color: blackTextColor,
                  fontWeight: FontWeight.w100,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultProfile(String? first, String? last, String? email) {
    final fullName = "${first ?? ""} ${last ?? ""}".trim();

    return Row(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: white,
            border: Border.all(color: primaryColor),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: ValueListenableBuilder<String>(
              valueListenable:
                  SessionController().normalUserProfileImageNotifier,
              builder: (context, imageUrl, child) {
                return _profileAvatar(imageUrl: imageUrl);
              },
            ),
          ),
        ),
        AppSpacing.width20,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(fullName.isEmpty ? "User" : fullName,
                style: AppTextStyle.labelSmall12),
            AppSpacing.height10,
            Text(
              (email ?? "user@example.com"),
              style: AppTextStyle.labelSmall.copyWith(
                color: blackTextColor,
                fontWeight: FontWeight.w100,
                fontSize: 11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNavTile(BuildContext context,
      {required Widget icon, required String label, VoidCallback? onTap}) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          contentPadding: AppSpacing.paddingH12,
          leading: icon,
          title: Text(label, style: AppTextStyle.displaySmall),
        ),
        Divider(color: appTheme.withOpacity(0.2)),
      ],
    );
  }

  Widget _buildTopShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          AppSpacing.width20,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 160, height: 14, color: white),
              const SizedBox(height: 8),
              Container(width: 100, height: 12, color: white),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMoreProfilesShimmer() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (_, __) => Divider(color: appTheme.withOpacity(0.2)),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: ListTile(
            leading: Container(height: 40, width: 40, color: white),
            title: Container(height: 14, width: 120, color: white),
            subtitle: Container(height: 10, width: 80, color: white),
          ),
        );
      },
    );
  }

  // ———————————————————— Dialogs ————————————————————

  void _confirmAccountDeletion(BuildContext context) {
    // Keep a root context to show nested dialog cleanly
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
              Icon(Icons.warning_amber_rounded, color: primaryColor, size: 28),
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
                  // YES BUTTON
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mintGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(dialogContext); // Close first dialog

                      Future.delayed(const Duration(milliseconds: 200), () {
                        showDialog(
                          context: rootContext,
                          builder: (_) {
                            return AlertDialog(
                              surfaceTintColor: white,
                              backgroundColor: white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              title: const Text("Request Submitted"),
                              content: Text(
                                "Thank you. Your request to delete your account has been submitted to our support team. Please allow up to 48 hours for processing.",
                                style: AppTextStyle.bodySmall,
                              ),
                              actions: [
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(rootContext);
                                  },
                                  child: const Text(
                                    "OK",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      });
                    },
                    child: const Text(
                      "Yes",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const Spacer(),
                  // NO BUTTON
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text(
                      "No",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
