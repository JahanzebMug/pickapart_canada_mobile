import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/bloc/vendor_account_bloc.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/widgets/all_profiles_shimmer_animation.dart';

class AllVendorProfiles extends StatefulWidget {
  const AllVendorProfiles({super.key});

  @override
  State<AllVendorProfiles> createState() => _AllVendorProfilesState();
}

class _AllVendorProfilesState extends State<AllVendorProfiles> {
  String? vendorId = MainBoxMixin.mainBox?.get(MainBoxKeys.vendorId.name);

  String? accountId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name);

  @override
  void initState() {
    context.read<VendorAccountBloc>().add(
          GetVendorProfileEvent(
            accountId: accountId ?? "",
            vendorID: vendorId,
          ),
        );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(child: BlocBuilder<VendorAccountBloc, VendorAccountState>(
      builder: (context, state) {
        if (state is GetVendorProfilesLoading) {
          return const VendorProfileShimmer();
        }

        if (state is GetVendorProfilesFailure) {
          return Center(child: Text("Error: ${state.error}"));
        }

        if (state is GetVendorProfilesSuccess) {
          final List<VendorProfileEntity> profiles =
              state.vendorProfileResponseEntity.data;

          return profiles.isEmpty
              ? Center(
                  child: Text("No Profile Found",
                      style: AppTextStyle.bodyMediumGreen),
                )
              : Padding(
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
                                    Navigator.pop(context);
                                  },
                                  icon: Image.asset(AppImages.singleBackBtn,
                                      height: 20,
                                      width: 20,
                                      color: blackTextColor)),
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
                          Align(
                            child: Text("Vendor Profiles",
                                style: AppTextStyle.titleMedium),
                          ),
                          AppSpacing.height20,
                          Text(
                            "Bussiness Accounts",
                            style: AppTextStyle.labelMediumGrey14,
                          ),
                          const Padding(
                            padding: AppSpacing.paddingV20,
                            child: Divider(color: appTheme),
                          ),
                          ...profiles.map((profile) {
                            final String businessName =
                                profile.businessName ?? "Unnamed Business";
                            final String email = profile.officialEmail;
                            final String location = profile.location;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: DottedBorder(
                                borderType: BorderType.RRect,
                                color: Colors.grey,
                                dashPattern: const [4.0, 4.0],
                                strokeWidth: 1.0,
                                radius: const Radius.circular(6),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(6)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Image.asset(
                                              AppImages.createProfile,
                                              height: 30,
                                              width: 30,
                                            ),
                                            AppSpacing.width20,
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(businessName,
                                                      style: AppTextStyle
                                                          .labelMediumGreen),
                                                  AppSpacing.height10,
                                                  Text(
                                                    "Email: $email",
                                                    style: AppTextStyle
                                                        .labelMediumGrey14,
                                                  ),
                                                  AppSpacing.height10,
                                                  Text(
                                                    "Location: $location",
                                                    style: AppTextStyle
                                                        .labelMediumGrey14,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        AppSpacing.height20,
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: CustomButton(
                                            text: "View Detail",
                                            onPressed: () {
                                              VendorSessionController()
                                                  .vendorProfile = profile;

                                              context.pushNamed(Routes
                                                  .vendorProfileStates.name);
                                            },
                                            textStyle: AppTextStyle
                                                .labelMediumGrey14
                                                .copyWith(
                                                    color: white,
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.normal),
                                            borderColor: primaryColor,
                                            backgroundColor: primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                );
        }

        return const SizedBox();
      },
    ));
  }
}
