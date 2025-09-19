// ignore_for_file: unused_field

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

class VendorProfileStates extends StatefulWidget {
  const VendorProfileStates({
    super.key,
  });

  @override
  State<VendorProfileStates> createState() => _VendorProfileStatesState();
}

class _VendorProfileStatesState extends State<VendorProfileStates> {
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  VendorProfileEntity? vendorProfile;
  bool isChecked = true;
  String userName = "";
  String userEmail = "";
  String phone = "";
  String bussinessName = "";
  String bussinessEmail = "";

  String bussinessAddress = "";
  String countryAndLoc = "";
  String bussinessPhone = "";

  /// ============= DOCS
  String bussinessProfileImg = "";
  String accountOwnerEmirateIdFront = "";
  String accountOwnerEmirateIdBack = "";
  String accountOwnerEmirateIdPassport = "";
  String bussinessOwnerEmirateIdFront = "";
  String bussinessOwnerEmirateIdBack = "";
  String bussinessOwnerEmirateIdPassport = "";
  String tradeLicenseDoc = "";
  String taxRegDoc = "";
  String proofOfAddress = "";

  // =======  REASONS
  String bussinessProfileImgReason = "";
  String accountOwnerEmirateIdFrontReason = "";
  String accountOwnerEmirateIdBackReason = "";
  String accountOwnerEmirateIdPassportReason = "";
  String bussinessOwnerEmirateIdFrontReason = "";
  String bussinessOwnerEmirateIdBackReason = "";
  String bussinessOwnerEmirateIdPassportReason = "";
  String tradeLicenseDocReason = "";
  String taxRegDoReason = "";
  String proofOfAddressReason = "";

  // =======  DOCS STATUS
  String bussinessProfileImgDocStatus = "";
  String accountOwnerEmirateIdFrontDocStatus = "";
  String accountOwnerEmirateIdBackDocStatus = "";
  String accountOwnerEmirateIdPassportDocStatus = "";
  String bussinessOwnerEmirateIdFrontDocStatus = "";
  String bussinessOwnerEmirateIdBackDocStatus = "";
  String bussinessOwnerEmirateIdPassportDocStatus = "";
  String tradeLicenseDocDocStatus = "";
  String taxRegDoDocStatus = "";
  String proofOfAddressDocStatus = "";

  /// =========== DOCS EXPIRY DATES
  String accountOwnerEmirateIdFrontExpiry = "";
  String accountOwnerEmirateIdBackExpiry = "";
  String accountOwnerEmirateIdPassportExpiry = "";
  String bussinessOwnerEmirateIdFrontExpiry = "";
  String bussinessOwnerEmirateIdBackExpiry = "";
  String bussinessOwnerEmirateIdPassportExpiry = "";
  String tradeLicenseDocExpiry = "";
  String taxRegDocExpiry = "";
  String proofOfAddressExpiry = "";

  @override
  void initState() {
    vendorProfile = VendorSessionController().vendorProfile;

    userName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";
    userEmail = "${MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? ""}";

    phone = "${MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? ""}";

    bussinessName = vendorProfile?.businessName ?? "";
    bussinessEmail = vendorProfile?.officialEmail ?? "";
    bussinessAddress = vendorProfile?.address ?? "";
    countryAndLoc =
        "${vendorProfile?.country ?? ""}  ${vendorProfile?.location ?? ""}";

    bussinessPhone = vendorProfile?.officialPhone ?? "";

    isChecked = vendorProfile?.isOwner == 1 ? true : false;

    //  =============  FETCH DOCS

    if (vendorProfile?.files != null) {
      for (var file in vendorProfile!.files) {
        final lastStateName =
            file.state.isNotEmpty ? file.state.last.reason : "";

        final lastDocStatus =
            file.state.isNotEmpty ? file.state.last.stateName : "";

        if (file.fileName.startsWith(FileNameConvention.bProfile)) {
          bussinessProfileImg = file.filePath;
          bussinessProfileImgReason = lastStateName;
        } else if (file.fileName
            .startsWith(FileNameConvention.authPersonBack)) {
          accountOwnerEmirateIdBack = file.filePath;
          accountOwnerEmirateIdBackExpiry = file.expiryDate.toString();
          accountOwnerEmirateIdBackReason = lastStateName;
          accountOwnerEmirateIdBackDocStatus = lastDocStatus;
        } else if (file.fileName
            .startsWith(FileNameConvention.authPersonFront)) {
          accountOwnerEmirateIdFront = file.filePath;
          accountOwnerEmirateIdFrontExpiry = file.expiryDate.toString();
          accountOwnerEmirateIdFrontReason = lastStateName;
          accountOwnerEmirateIdFrontDocStatus = lastDocStatus;
        }

        // else if (file.fileName.startsWith("Passport_")) {
        //   accountOwnerEmirateIdPassport = file.filePath;
        //   accountOwnerEmirateIdPassportExpiry = file.expiryDate.toString();
        //   accountOwnerEmirateIdPassportReason = lastStateName;
        //   accountOwnerEmirateIdPassportDocStatus = lastDocStatus;
        // }

        else if (file.fileName.startsWith(FileNameConvention.emBack)) {
          bussinessOwnerEmirateIdBack = file.filePath;
          bussinessOwnerEmirateIdBackExpiry = file.expiryDate.toString();
          bussinessOwnerEmirateIdBackReason = lastStateName;

          bussinessOwnerEmirateIdBackDocStatus = lastDocStatus;
        } else if (file.fileName.startsWith(FileNameConvention.emFront)) {
          bussinessOwnerEmirateIdFront = file.filePath;
          bussinessOwnerEmirateIdFrontExpiry = file.expiryDate.toString();
          bussinessOwnerEmirateIdFrontReason = lastStateName;

          bussinessOwnerEmirateIdFrontDocStatus = lastDocStatus;
        } else if (file.fileName.startsWith(FileNameConvention.passport)) {
          bussinessOwnerEmirateIdPassport = file.filePath;
          bussinessOwnerEmirateIdPassportExpiry = file.expiryDate.toString();
          bussinessOwnerEmirateIdPassportReason = lastStateName;
          bussinessOwnerEmirateIdPassportDocStatus = lastDocStatus;
        } else if (file.fileName.startsWith(FileNameConvention.proof)) {
          proofOfAddress = file.filePath;
          proofOfAddressExpiry = file.expiryDate.toString();
          proofOfAddressReason = lastStateName;
          proofOfAddressDocStatus = lastDocStatus;
        } else if (file.fileName.startsWith(FileNameConvention.tax)) {
          taxRegDoc = file.filePath;
          taxRegDocExpiry = file.expiryDate.toString();
          taxRegDoReason = lastStateName;

          taxRegDoDocStatus = lastDocStatus;
        } else if (file.fileName.startsWith(FileNameConvention.trad)) {
          tradeLicenseDoc = file.filePath;
          tradeLicenseDocExpiry = file.expiryDate.toString();
          tradeLicenseDocReason = lastStateName;
          tradeLicenseDocDocStatus = lastDocStatus;
        }
      }
    }

    super.initState();
  }

  Color getStatusColor({String? status}) {
    if (status == VendorProfileStatus.approved) {
      return primaryColor;
    }

    if (status == VendorProfileStatus.rejected) {
      return darkRed;
    }

    if (status == VendorProfileStatus.amendment) {
      return const Color.fromARGB(255, 243, 194, 6);
    }

    if (status == VendorProfileStatus.pending) {
      return mediumGrey;
    }

    return primaryColor;
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      isSingleChildScrollView: true,
      child: Container(
        margin: AppSpacing.paddingH10V20,
        width: double.infinity,
        decoration: customContainerDecoration(
            borderRadius: 6, color: white, borderColor: primaryColor),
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
                          height: 20, width: 20, color: blackTextColor)),
                  AppSpacing.width20,
                  Text(
                    "Back",
                    style:
                        AppTextStyle.labelSmall.copyWith(color: blackTextColor),
                  ),
                ],
              ),
              AppSpacing.height20,
              Align(
                child: Text("Profile State", style: AppTextStyle.titleMedium),
              ),

              AppSpacing.height30,
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Bussiness Profile",
                    style: AppTextStyle.inter500W14,
                  ),
                  const Spacer(),
                  Container(
                    decoration: customContainerDecoration(
                        borderRadius: 6,
                        color: getStatusColor(
                            status: vendorProfile?.vendorState.last.stateName)),
                    child: Padding(
                      padding: AppSpacing.paddingH20V10,
                      child: Text(
                        vendorProfile?.vendorState.last.stateName ?? "",
                        style: AppTextStyle.labelMedium,
                      ),
                    ),
                  ),
                ],
              ),

              AppSpacing.height20,
              Text(
                "Account Owner Details",
                style: AppTextStyle.inter500W14,
              ),
              AppSpacing.height20,
              Container(
                width: double.infinity,
                decoration: customContainerDecoration(
                    borderColor: primaryColor, borderRadius: 6, color: white),
                child: Padding(
                  padding: AppSpacing.paddingH10V20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: CustomButton(
                            height: 30,
                            text: "Edit",
                            borderColor: primaryColor,
                            backgroundColor: white,
                            onPressed: () {
                              VendorSessionController().vendorProfile =
                                  vendorProfile;
                              context.pushNamed(
                                  Routes.updateNormalUserProfile.name);
                            },
                            textStyle: AppTextStyle.bodyMediumGreen10),
                      ),
                      AppSpacing.height10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                valueListenable: SessionController()
                                    .normalUserProfileImageNotifier,
                                builder: (context, imageUrl, child) {
                                  return imageUrl.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl: imageUrl,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              const Center(
                                            child: SpinKitCircle(
                                              color: primaryColor,
                                              size: 20,
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Image.asset(
                                                  AppImages.defaultImage,
                                                  fit: BoxFit.cover),
                                        )
                                      : Image.asset(AppImages.defaultImage,
                                          fit: BoxFit.cover);
                                },
                              ),
                            ),
                          ),
                          AppSpacing.width20,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userName,
                                  style: AppTextStyle.titleMedium,
                                ),
                                Text(
                                  userEmail,
                                  style: AppTextStyle.bodySmall,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height20,
                      Row(
                        children: [
                          Text(
                            "Name : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Text(
                            userName,
                            style: AppTextStyle.bodySmall,
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Text(
                            "Email Address : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              userEmail,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Phone Number: ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              phone,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: AppSpacing.paddingV12,
                        child: Divider(
                          color: lightBlue,
                        ),
                      ),
                      Row(
                        children: [
                          Checkbox(
                            activeColor: Colors.blue,
                            focusColor: Colors.blue,
                            checkColor: white,
                            value: vendorProfile?.isOwner == 0 ? false : true,
                            onChanged: null,
                          ),
                          Expanded(
                            child: Text(
                              'I am the owner of the business',
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            activeColor: Colors.blue,
                            focusColor: Colors.blue,
                            checkColor: white,
                            value: vendorProfile?.iAdmitNotOwner == 0
                                ? false
                                : true,
                            onChanged: null,
                          ),
                          Expanded(
                            child: Text(
                              'I am not the owner of the business',
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),

              //===========================================  Account Owner Documents

              vendorProfile?.isOwner == 0
                  ? const SizedBox()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppSpacing.height20,
                        Text(
                          "Account Owner Document",
                          style: AppTextStyle.inter500W14,
                        ),
                        accountOwnerEmirateIdFront == ""
                            ? const SizedBox()
                            : AppSpacing.height20,
                        accountOwnerEmirateIdFront == ""
                            ? const SizedBox()
                            : Container(
                                width: double.infinity,
                                decoration: customContainerDecoration(
                                    borderColor: primaryColor,
                                    borderRadius: 6,
                                    color: white),
                                child: Padding(
                                  padding: AppSpacing.paddingH10V20,
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            AppImages.uploadPdf,
                                            height: 40,
                                            width: 40,
                                          ),
                                          AppSpacing.width20,
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Driving License Front Side",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                Text(
                                                  "Expiring Date: ${formatDateOnly(accountOwnerEmirateIdFrontExpiry)}",
                                                  style: AppTextStyle.bodySmall,
                                                ),
                                                AppSpacing.height10,
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Status : ",
                                                      style: AppTextStyle
                                                          .labelSmall,
                                                    ),
                                                    AppSpacing.width10,
                                                    Text(
                                                      accountOwnerEmirateIdFrontDocStatus,
                                                      style: AppTextStyle
                                                          .labelSmall
                                                          .copyWith(
                                                              color: cherryRed),
                                                    ),
                                                  ],
                                                ),
                                                AppSpacing.height10,
                                                accountOwnerEmirateIdFrontDocStatus ==
                                                        VendorProfileStatus
                                                            .approved
                                                    ? const SizedBox()
                                                    : Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Reason : ",
                                                            style: AppTextStyle
                                                                .labelSmall,
                                                          ),
                                                          AppSpacing.width10,
                                                          Expanded(
                                                            child: Text(
                                                              accountOwnerEmirateIdFrontReason,
                                                              style: AppTextStyle
                                                                  .labelSmall
                                                                  .copyWith(
                                                                      color:
                                                                          cherryRed),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                AppSpacing.height10,
                                                Align(
                                                  alignment:
                                                      Alignment.bottomRight,
                                                  child: CustomButton(
                                                      text: "View",
                                                      borderColor: mintGreen,
                                                      backgroundColor:
                                                          mintGreen,
                                                      onPressed: () {
                                                        FilePreviewServiceDia
                                                            .previewFile(
                                                          context: context,
                                                          fileUrl:
                                                              accountOwnerEmirateIdFront,
                                                          scaffoldMessenger:
                                                              ScaffoldMessenger
                                                                  .of(context),
                                                        );
                                                      },
                                                      textStyle: AppTextStyle
                                                          .bodyMedium),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      accountOwnerEmirateIdFront == ""
                                          ? const SizedBox()
                                          : const Padding(
                                              padding: AppSpacing.paddingV12,
                                              child: Divider(
                                                color: lightBlue,
                                              ),
                                            ),
                                      accountOwnerEmirateIdBack == ""
                                          ? const SizedBox()
                                          : Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Image.asset(
                                                  AppImages.uploadPdf,
                                                  height: 40,
                                                  width: 40,
                                                ),
                                                AppSpacing.width20,
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Driving License Back Side",
                                                        style: AppTextStyle
                                                            .labelSmall,
                                                      ),
                                                      AppSpacing.height10,
                                                      Row(
                                                        children: [
                                                          Text(
                                                            "Status : ",
                                                            style: AppTextStyle
                                                                .labelSmall,
                                                          ),
                                                          AppSpacing.width10,
                                                          Expanded(
                                                            child: Text(
                                                              accountOwnerEmirateIdBackDocStatus,
                                                              style: AppTextStyle
                                                                  .labelSmall
                                                                  .copyWith(
                                                                      color:
                                                                          cherryRed),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      AppSpacing.height10,
                                                      accountOwnerEmirateIdBackDocStatus ==
                                                              VendorProfileStatus
                                                                  .approved
                                                          ? const SizedBox()
                                                          : Row(
                                                              children: [
                                                                Text(
                                                                  "Reason : ",
                                                                  style: AppTextStyle
                                                                      .labelSmall,
                                                                ),
                                                                AppSpacing
                                                                    .width10,
                                                                Expanded(
                                                                  child: Text(
                                                                    accountOwnerEmirateIdBackReason,
                                                                    style: AppTextStyle
                                                                        .labelSmall
                                                                        .copyWith(
                                                                            color:
                                                                                cherryRed),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                      AppSpacing.height10,
                                                      Align(
                                                        alignment: Alignment
                                                            .bottomRight,
                                                        child: CustomButton(
                                                            text: "View",
                                                            borderColor:
                                                                mintGreen,
                                                            backgroundColor:
                                                                mintGreen,
                                                            onPressed: () {
                                                              FilePreviewServiceDia
                                                                  .previewFile(
                                                                context:
                                                                    context,
                                                                fileUrl:
                                                                    accountOwnerEmirateIdBack,
                                                                scaffoldMessenger:
                                                                    ScaffoldMessenger.of(
                                                                        context),
                                                              );
                                                            },
                                                            textStyle:
                                                                AppTextStyle
                                                                    .bodyMedium),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                      bussinessOwnerEmirateIdPassport == ""
                                          ? const SizedBox()
                                          : const Padding(
                                              padding: AppSpacing.paddingV12,
                                              child: Divider(
                                                color: lightBlue,
                                              ),
                                            ),
                                      bussinessOwnerEmirateIdPassport == ""
                                          ? const SizedBox()
                                          : Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Image.asset(
                                                  AppImages.uploadPdf,
                                                  height: 40,
                                                  width: 40,
                                                ),
                                                AppSpacing.width20,
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Passport (optional)",
                                                        style: AppTextStyle
                                                            .labelSmall,
                                                      ),
                                                      Text(
                                                        "Expiring Date:   ${formatDateOnly(bussinessOwnerEmirateIdPassportExpiry)}",
                                                        style: AppTextStyle
                                                            .bodySmall,
                                                      ),
                                                      AppSpacing.height10,
                                                      Row(
                                                        children: [
                                                          Text(
                                                            "Status : ",
                                                            style: AppTextStyle
                                                                .labelSmall,
                                                          ),
                                                          AppSpacing.width10,
                                                          Expanded(
                                                            child: Text(
                                                              bussinessOwnerEmirateIdPassportDocStatus,
                                                              style: AppTextStyle
                                                                  .labelSmall
                                                                  .copyWith(
                                                                      color:
                                                                          cherryRed),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      AppSpacing.height10,
                                                      bussinessOwnerEmirateIdPassportDocStatus ==
                                                              VendorProfileStatus
                                                                  .approved
                                                          ? const SizedBox()
                                                          : Row(
                                                              children: [
                                                                Text(
                                                                  "Reason : ",
                                                                  style: AppTextStyle
                                                                      .labelSmall,
                                                                ),
                                                                AppSpacing
                                                                    .width10,
                                                                Expanded(
                                                                  child: Text(
                                                                    bussinessOwnerEmirateIdPassportReason,
                                                                    style: AppTextStyle
                                                                        .labelSmall
                                                                        .copyWith(
                                                                            color:
                                                                                cherryRed),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                      AppSpacing.height10,
                                                      Align(
                                                        alignment: Alignment
                                                            .bottomRight,
                                                        child: CustomButton(
                                                            text: "View",
                                                            borderColor:
                                                                mintGreen,
                                                            backgroundColor:
                                                                mintGreen,
                                                            onPressed: () {
                                                              FilePreviewServiceDia
                                                                  .previewFile(
                                                                context:
                                                                    context,
                                                                fileUrl:
                                                                    bussinessOwnerEmirateIdPassport,
                                                                scaffoldMessenger:
                                                                    ScaffoldMessenger.of(
                                                                        context),
                                                              );
                                                            },
                                                            textStyle:
                                                                AppTextStyle
                                                                    .bodyMedium),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ],
                                  ),
                                ),
                              ),
                      ],
                    ),

              //===========================================  Bussiness Owner Documents

              AppSpacing.height20,
              Text(
                "Business Owner’s Documents",
                style: AppTextStyle.inter500W14,
              ),

              AppSpacing.height20,
              Container(
                width: double.infinity,
                decoration: customContainerDecoration(
                    borderColor: primaryColor, borderRadius: 6, color: white),
                child: Padding(
                  padding: AppSpacing.paddingH10V20,
                  child: Column(
                    children: [
                      bussinessOwnerEmirateIdFront == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Driving License Front Side",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      Text(
                                        "Expiring Date:   ${formatDateOnly(bussinessOwnerEmirateIdFrontExpiry)}",
                                        style: AppTextStyle.bodySmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              bussinessOwnerEmirateIdFrontDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      AppSpacing.height10,
                                      bussinessOwnerEmirateIdFrontDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    bussinessOwnerEmirateIdFrontReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl:
                                                    bussinessOwnerEmirateIdFront,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                      bussinessOwnerEmirateIdFront == ""
                          ? const SizedBox()
                          : const Padding(
                              padding: AppSpacing.paddingV12,
                              child: Divider(
                                color: lightBlue,
                              ),
                            ),
                      bussinessOwnerEmirateIdBack == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Driving License Back Side",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              bussinessOwnerEmirateIdBackDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      AppSpacing.height10,
                                      bussinessOwnerEmirateIdBackDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    bussinessOwnerEmirateIdBackReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl:
                                                    bussinessOwnerEmirateIdBack,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                      bussinessOwnerEmirateIdBack == ""
                          ? const SizedBox()
                          : const Padding(
                              padding: AppSpacing.paddingV12,
                              child: Divider(
                                color: lightBlue,
                              ),
                            ),
                      bussinessOwnerEmirateIdPassport == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Passport (optional)",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      Text(
                                        "Expiring Date:   ${formatDateOnly(bussinessOwnerEmirateIdPassportExpiry)}",
                                        style: AppTextStyle.bodySmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              bussinessOwnerEmirateIdPassportDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      AppSpacing.height10,
                                      bussinessOwnerEmirateIdPassportDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    bussinessOwnerEmirateIdPassportReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl:
                                                    bussinessOwnerEmirateIdPassport,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),

              //=====================================   Business Details
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(
                  color: lightBlue,
                ),
              ),
              Text(
                "Business Details",
                style: AppTextStyle.inter500W14,
              ),
              AppSpacing.height20,
              Container(
                width: double.infinity,
                decoration: customContainerDecoration(
                    borderColor: primaryColor, borderRadius: 6, color: white),
                child: Padding(
                  padding: AppSpacing.paddingH10V20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: CustomButton(
                            height: 30,
                            text: "Edit",
                            borderColor: primaryColor,
                            backgroundColor: white,
                            onPressed: () {
                              VendorSessionController().vendorProfile =
                                  vendorProfile;

                              context
                                  .pushNamed(Routes.updateVendorProfile.name);

                              debugPrint(
                                  "VENDOR ID IS ${VendorSessionController().vandorId = vendorProfile?.id.toString() ?? ""}");
                            },
                            textStyle: AppTextStyle.bodyMediumGreen10),
                      ),
                      AppSpacing.height10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          bussinessProfileImg == ""
                              ? GestureDetector(
                                  onTap: () async {},
                                  child: Image.asset(
                                    AppImages.uploadUserImage,
                                    height: 60,
                                    width: 60,
                                  ),
                                )
                              : Container(
                                  height: 40,
                                  width: 40,
                                  decoration: customContainerDecoration(
                                    borderColor: primaryColor,
                                    borderRadius: 6,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.network(
                                      height: 40,
                                      width: 40,
                                      bussinessProfileImg,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                          AppSpacing.width20,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                bussinessName,
                                style: AppTextStyle.titleMedium,
                              ),
                              Text(
                                bussinessEmail,
                                style: AppTextStyle.bodySmall,
                              )
                            ],
                          ),
                        ],
                      ),
                      AppSpacing.height20,
                      Row(
                        children: [
                          Text(
                            "Business Name : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              bussinessName,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Text(
                            "Vendor Location : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              bussinessAddress,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Text(
                            "Country & Location : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              countryAndLoc,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Text(
                            "Email Address : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              bussinessEmail,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.height10,
                      Row(
                        children: [
                          Text(
                            "Phone Number : ",
                            style: AppTextStyle.montserratSemiBold13Reg,
                          ),
                          Expanded(
                            child: Text(
                              bussinessPhone,
                              style: AppTextStyle.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              //===========================================  Bussiness Documents
              const Padding(
                padding: AppSpacing.paddingV20,
                child: Divider(
                  color: lightBlue,
                ),
              ),

              Text(
                "Bussiness Document",
                style: AppTextStyle.inter500W14,
              ),

              AppSpacing.height20,
              Container(
                width: double.infinity,
                decoration: customContainerDecoration(
                    borderColor: primaryColor, borderRadius: 6, color: white),
                child: Padding(
                  padding: AppSpacing.paddingH20V20,
                  child: Column(
                    children: [
                      tradeLicenseDoc == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Trade License Document",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      Text(
                                        "Expiring Date: ${formatDateOnly(tradeLicenseDocExpiry)}",
                                        style: AppTextStyle.bodySmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              tradeLicenseDocDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      AppSpacing.height10,
                                      tradeLicenseDocDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    tradeLicenseDocReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl: tradeLicenseDoc,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                      tradeLicenseDoc == ""
                          ? const SizedBox()
                          : const Padding(
                              padding: AppSpacing.paddingV12,
                              child: Divider(
                                color: lightBlue,
                              ),
                            ),
                      taxRegDoc == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Tax Registration Document",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      Text(
                                        "Expiring Date: ${formatDateOnly(taxRegDocExpiry)}",
                                        style: AppTextStyle.bodySmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              taxRegDoDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      taxRegDoDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : AppSpacing.height10,
                                      taxRegDoDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    taxRegDoReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl: taxRegDoc,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                      taxRegDoc == ""
                          ? const SizedBox()
                          : const Padding(
                              padding: AppSpacing.paddingV12,
                              child: Divider(
                                color: lightBlue,
                              ),
                            ),
                      proofOfAddress == ""
                          ? const SizedBox()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                  width: 40,
                                ),
                                AppSpacing.width20,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Proof Of Address Document",
                                        style: AppTextStyle.labelSmall,
                                      ),
                                      Text(
                                        "Expiring Date: ${formatDateOnly(proofOfAddressExpiry)}",
                                        style: AppTextStyle.bodySmall,
                                      ),
                                      AppSpacing.height10,
                                      Row(
                                        children: [
                                          Text(
                                            "Status : ",
                                            style: AppTextStyle.labelSmall,
                                          ),
                                          AppSpacing.width10,
                                          Expanded(
                                            child: Text(
                                              proofOfAddressDocStatus,
                                              style: AppTextStyle.labelSmall
                                                  .copyWith(color: cherryRed),
                                            ),
                                          ),
                                        ],
                                      ),
                                      AppSpacing.height10,
                                      proofOfAddressDocStatus ==
                                              VendorProfileStatus.approved
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                Text(
                                                  "Reason : ",
                                                  style:
                                                      AppTextStyle.labelSmall,
                                                ),
                                                AppSpacing.width10,
                                                Expanded(
                                                  child: Text(
                                                    proofOfAddressReason,
                                                    style: AppTextStyle
                                                        .labelSmall
                                                        .copyWith(
                                                            color: cherryRed),
                                                  ),
                                                ),
                                              ],
                                            ),
                                      AppSpacing.height10,
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: CustomButton(
                                            text: "View",
                                            borderColor: mintGreen,
                                            backgroundColor: mintGreen,
                                            onPressed: () {
                                              FilePreviewServiceDia.previewFile(
                                                context: context,
                                                fileUrl: proofOfAddress,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                              );
                                            },
                                            textStyle: AppTextStyle.bodyMedium),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String formatDateOnly(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);

      return dateTime.toIso8601String().split('T').first;
    } catch (e) {
      return dateTimeString;
    }
  }
}
