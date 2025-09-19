// ignore_for_file: use_build_context_synchronously

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/bloc/vendor_account_bloc.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/widgets/check_profile_verification_loading.dart';

class CheckProfileVerificationSection extends StatefulWidget {
  const CheckProfileVerificationSection({super.key});

  @override
  State<CheckProfileVerificationSection> createState() =>
      _CheckProfileVerificationSectionState();
}

class _CheckProfileVerificationSectionState
    extends State<CheckProfileVerificationSection> {
  String accountId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";

  @override
  void initState() {
    super.initState();
    context.read<VendorAccountBloc>().add(
          GetProfileByIdEvent(accountId: accountId),
        );
  }

  void saveVendorAccountLength(int length) async {
    await MainBoxMixin().addData(MainBoxKeys.totalVendorAccount, length);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VendorAccountBloc, VendorAccountState>(
      builder: (context, state) {
        if (state is GetProfilesByIdLoading) {
          return buildLoading();
        }

        if (state is GetProfilesByIdFailure) {
          return BaseLayout(
            child: Center(child: Text("Error: ${state.error}")),
          );
        }

        if (state is GetProfilesByIdSuccess) {
          final profiles = state.getProfileByIdEntity.data;
          saveVendorAccountLength(profiles.length);
          return BaseLayout(
            isSingleChildScrollView: true,
            child: _buildVerifiedProfiles(profiles),
          );
        }

        // Default loading fallback
        return buildLoading();
      },
    );
  }

  Widget _buildVerifiedProfiles(List<VendorProfileEntity> profiles) {
    return Padding(
      padding: AppSpacing.paddingH10V20,
      child: Container(
        width: double.infinity,
        decoration: customContainerDecoration(
          borderColor: primaryColor,
          borderRadius: 6,
        ),
        child: Padding(
          padding: AppSpacing.paddingH20V20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                      onPressed: () {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        } else {
                          context.goNamed(Routes.home.name);
                        }
                      },
                      icon: Image.asset(AppImages.singleBackBtn,
                          height: 20, width: 20, color: blackTextColor)),
                  AppSpacing.width20,
                  Align(
                    child: Text(
                      "Back",
                      style: AppTextStyle.labelSmall
                          .copyWith(color: blackTextColor),
                    ),
                  ),
                ],
              ),
              AppSpacing.height20,
              Text("Account Management", style: AppTextStyle.titleMedium),
              AppSpacing.height20,
              _buildVerificationBanner(profiles),
              AppSpacing.height20,
              Align(
                alignment: Alignment.bottomRight,
                child: CustomButton(
                  text: "Create Business Account",
                  textStyle: AppTextStyle.bodyMedium,
                  onPressed: () {
                    context.pushNamed(Routes.userProfile.name);
                  },
                ),
              ),
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(color: appTheme),
              ),
              profiles.isEmpty
                  ? const SizedBox()
                  : Text("Business Account", style: AppTextStyle.bodySmall),
              profiles.isEmpty
                  ? const SizedBox()
                  : const Padding(
                      padding: AppSpacing.paddingV20,
                      child: Divider(color: appTheme),
                    ),
              ...profiles.map(_buildProfileCard).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(VendorProfileEntity profile) {
    final businessName = profile.businessName ?? "Unnamed Business";
    final vendorId = profile.vendId;
    final email = profile.officialEmail ?? "N/A";
    final location = profile.location ?? "Unknown";

    final latestState = profile.vendorState.isNotEmpty
        ? (profile.vendorState
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt)))
            .first
        : null;

    final profileStatus = latestState?.stateName ?? "Not Verified";
    final isProfileApproved = profileStatus == "Approved";

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: DottedBorder(
        borderType: BorderType.RRect,
        color: Colors.grey,
        dashPattern: const [4.0, 4.0],
        strokeWidth: 1.0,
        radius: const Radius.circular(6),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          child: Padding(
            padding: AppSpacing.paddingH10V20,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    decoration: BoxDecoration(
                      color: getStatusColor(status: profileStatus),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Text(
                        profileStatus,
                        style: AppTextStyle.bodyMedium,
                      ),
                    ),
                  ),
                ),
                AppSpacing.height10,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(AppImages.createProfile, height: 40, width: 40),
                    AppSpacing.width20,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          businessName,
                          style: AppTextStyle.labelMediumPrimary12,
                        ),
                        AppSpacing.height10,
                        Text("Email: $email",
                            style: AppTextStyle.bodySmall
                                .copyWith(color: Colors.black54, fontSize: 12)),
                        AppSpacing.height10,
                        Text("Location: $location",
                            style: AppTextStyle.bodySmall
                                .copyWith(color: Colors.black54, fontSize: 12)),
                        AppSpacing.height10,
                        Align(
                          alignment: Alignment.bottomRight,
                          child: CustomButton(
                            text: isProfileApproved
                                ? "Go to Dashboard"
                                : "Awaits Verification",
                            onPressed: () async {
                              if (isProfileApproved) {
                                await MainBoxMixin()
                                    .addData(MainBoxKeys.vendorId, vendorId);

                                String vendorID = MainBoxMixin.mainBox
                                        ?.get(MainBoxKeys.vendorId.name) ??
                                    "";
                                VendorSessionController().vandorId = vendorID;
                                debugPrint(
                                    "SESSION VENDOR ID IS ${VendorSessionController().vandorId}");

                                context.pushReplacementNamed(
                                    Routes.vendorDashboardMain.name);
                              } else {
                                showMessageDialog(
                                    context, "Your profile is not approved",
                                    isWarning: true);
                              }
                            },
                            textStyle: AppTextStyle.montserratSemiBold13Reg
                                .copyWith(
                                    color:
                                        isProfileApproved ? white : appTheme),
                            borderColor:
                                isProfileApproved ? primaryColor : appTheme,
                            backgroundColor:
                                isProfileApproved ? primaryColor : white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationBanner(List<VendorProfileEntity> profiles) {
    List<String> latestStatuses = profiles.map((profile) {
      if (profile.vendorState.isEmpty) return "";
      final sortedStates = [...profile.vendorState]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return sortedStates.first.stateName;
    }).toList();

    VendorProfileEntity? firstApprovedProfile =
        profiles.cast<VendorProfileEntity?>().firstWhere(
      (profile) {
        if (profile == null || profile.vendorState.isEmpty) return false;
        final sortedStates = [...profile.vendorState]
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return sortedStates.first.stateName == VendorProfileStatus.approved;
      },
      orElse: () => null,
    );

    bool isAnyApproved = latestStatuses.contains(VendorProfileStatus.approved);
    bool areAllNotApproved =
        latestStatuses.every((s) => s == VendorProfileStatus.rejected);
    bool isAnyNeedAmendments =
        latestStatuses.contains(VendorProfileStatus.amendment);
    bool isAnyUnderReview =
        latestStatuses.contains(VendorProfileStatus.pending);

    String title = "";
    String subtitle = "";
    String footer = "";

    if (isAnyApproved) {
      title = "Account is Approved";
      subtitle =
          "Great news! Your account has been verified and approved on Pickapart.ca.";
      footer = "You can now enjoy full access to the Dashboard.";
    } else if (areAllNotApproved) {
      title = "Account Approval Rejected";
      subtitle =
          "Unfortunately, we couldn't approve your account due to incomplete information";
      footer = "Please review and re-submit the required information.";
    } else if (isAnyNeedAmendments) {
      title = "Action Required: Amend Your Submission";
      subtitle = "Some details in your account need correction before approval";
      footer = "Please edit Profile and make the updates.";
    } else if (isAnyUnderReview) {
      title = "Account is Under Review";
      subtitle =
          "Your account is currently under review. We’ll notify you as soon as it's approved.";
      footer = "Thanks for your patience";
    } else {
      title = "Account is Under Review";
      subtitle =
          "Your account is currently under review. We’ll notify you as soon as it's approved.";
      footer = "Thanks for your patience";
    }

    return Container(
      decoration: customContainerDecoration(
        borderColor: isAnyApproved ? primaryColor : deepRed,
        borderRadius: 6,
      ),
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.insert_invitation_outlined),
            AppSpacing.width20,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    softWrap: true,
                    style: AppTextStyle.bodyLarge.copyWith(
                      color: _getStatusColor(latestStatuses),
                      fontSize: 16,
                    ),
                  ),
                  AppSpacing.height10,
                  Text(
                    subtitle,
                    softWrap: true,
                    style: AppTextStyle.bodySmall.copyWith(fontSize: 12),
                  ),
                  AppSpacing.height10,
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      Text(
                        footer,
                        softWrap: true,
                        style: AppTextStyle.bodySmall.copyWith(fontSize: 12),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (isAnyApproved) {
                            VendorSessionController().vandorId =
                                firstApprovedProfile?.vendId ?? "";
                            context.goNamed(Routes.vendorDashboardMain.name);
                          } else {}
                        },
                        child: Text(
                          isAnyApproved ? " Go to Dashboard" : " Check Status",
                          style: AppTextStyle.bodySmall
                              .copyWith(fontSize: 12, color: primaryColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Color getStatusColor({String? status}) {
    if (status == VendorProfileStatus.approved) return primaryColor;
    if (status == VendorProfileStatus.rejected) return darkRed;
    if (status == VendorProfileStatus.amendment) {
      return const Color.fromARGB(255, 243, 194, 6);
    }
    if (status == VendorProfileStatus.pending) return mediumGrey;
    return primaryColor;
  }

  Color _getStatusColor(List<String> statuses) {
    if (statuses.contains(VendorProfileStatus.approved)) return primaryColor;
    if (statuses.every((s) => s == VendorProfileStatus.rejected)) {
      return darkRed;
    }
    if (statuses.contains(VendorProfileStatus.amendment)) {
      return const Color.fromARGB(255, 243, 194, 6);
    }
    if (statuses.contains(VendorProfileStatus.pending)) return mediumGrey;
    return primaryColor;
  }
}
