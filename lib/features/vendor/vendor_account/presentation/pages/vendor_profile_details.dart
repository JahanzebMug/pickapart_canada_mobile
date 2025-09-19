import 'package:flutter/material.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';
import 'package:picksapart/core/theme/decorations.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/staric_with_text_widget.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/presentation/pages/update_vendor_profile.dart';

class VendorProfileDetailsMob extends StatefulWidget {
  const VendorProfileDetailsMob({super.key});

  @override
  State<VendorProfileDetailsMob> createState() =>
      _VendorProfileDetailsMobState();
}

class _VendorProfileDetailsMobState extends State<VendorProfileDetailsMob> {
  VendorProfileEntity? vendorProfile;
  String ownerName = "";
  String ownerEmail = "";
  String ownerPhone = "";
  bool isNotOwner = false;
  bool isOwner = false;
  bool authorizedAgreement = false;
  bool termAndCondition = false;

  // =============  DATA WILL BE SET IN THESE VARAIBLE COMINF FROM MODEL

  String bussinessProfileImg = "";
  String accountOwnerEmirateIdFrontPath = "";
  String accountOwnerEmirateIdBackPath = "";
  String accountOwnerEmirateIdPassportPath = "";
  String bussinessOwnerEmirateIdFrontPath = "";
  String bussinessOwnerEmirateIdBackPath = "";
  String bussinessOwnerEmirateIdPassportPath = "";
  String tradeLicenseDocPath = "";
  String taxRegDocPath = "";
  String proofOfAddressPath = "";
  // =========== Expiry date
  DateTime? emiratesIdFrontExpiryAccountOwner;
  DateTime? emiratesIdBackExpiryAccountOwner;
  DateTime? passportExpiryAccountOwner;
  DateTime? emiratesIdFrontExpiryBusinessOwner;
  DateTime? emiratesIdBackExpiryBusinessOwner;
  DateTime? passportExpiryBusinessOwner;
  DateTime? tradeLicenseExpiryBusinessOwner;
  DateTime? taxRegistrationExpiryBusinessOwner;
  DateTime? proofOfAddressExpiryBusinessOwner;

  @override
  void initState() {
    vendorProfile = VendorSessionController().vendorProfile;

    ownerName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

    ownerEmail = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    ownerPhone = MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    // ==========BUSIESS DETAIL DATA

    isNotOwner = vendorProfile?.iAdmitNotOwner == 1 ? true : false;
    isOwner = vendorProfile?.isOwner == 1 ? true : false;

    // =====SETTING EXPIRY DATES AND PICTURE

    if (vendorProfile?.files != null) {
      for (var file in vendorProfile!.files) {
        debugPrint("Processing file: ${file.fileName}");

        if (file.fileName.startsWith("${FileNameConvention.bProfile}_")) {
          debugPrint("Matched B_Profile_: ${file.filePath}");
          bussinessProfileImg = file.filePath;
        } else if (file.fileName
            .startsWith("${FileNameConvention.authPersonBack}_")) {
          debugPrint("Matched Auth_Person_Back_: ${file.filePath}");
          accountOwnerEmirateIdBackPath = file.filePath;
        } else if (file.fileName
            .startsWith("${FileNameConvention.authPersonFront}_")) {
          debugPrint("Matched Auth_Person_Front_: ${file.filePath}");
          accountOwnerEmirateIdFrontPath = file.filePath;
          emiratesIdFrontExpiryAccountOwner = file.expiryDate;
        } else if (file.fileName.startsWith("${FileNameConvention.emBack}_")) {
          debugPrint("Matched Em_Back_: ${file.filePath}");
          bussinessOwnerEmirateIdBackPath = file.filePath;
        } else if (file.fileName.startsWith("${FileNameConvention.emFront}_")) {
          debugPrint("Matched Em_Front_: ${file.filePath}");
          bussinessOwnerEmirateIdFrontPath = file.filePath;
          emiratesIdFrontExpiryBusinessOwner = file.expiryDate;
        } else if (file.fileName
            .startsWith("${FileNameConvention.passport}_")) {
          debugPrint("Matched Em_Passport_: ${file.filePath}");
          bussinessOwnerEmirateIdPassportPath = file.filePath;
          passportExpiryBusinessOwner = file.expiryDate;
        } else if (file.fileName.startsWith("${FileNameConvention.proof}_")) {
          debugPrint("Matched Proof_: ${file.filePath}");
          proofOfAddressPath = file.filePath;
          proofOfAddressExpiryBusinessOwner = file.expiryDate;
        } else if (file.fileName.startsWith("${FileNameConvention.tax}_")) {
          debugPrint("Matched Tax_: ${file.filePath}");
          taxRegDocPath = file.filePath;
          taxRegistrationExpiryBusinessOwner = file.expiryDate;
        } else if (file.fileName.startsWith("${FileNameConvention.trad}_")) {
          debugPrint("Matched Trad_: ${file.filePath}");
          tradeLicenseDocPath = file.filePath;
          tradeLicenseExpiryBusinessOwner = file.expiryDate;
        }
      }
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
              padding: AppSpacing.paddingH10V20,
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
                            height: 20, width: 20, color: blackTextColor),
                      ),
                      Text(
                        "Back",
                        style: AppTextStyle.labelSmall
                            .copyWith(color: blackTextColor),
                      ),
                    ],
                  ),
                  AppSpacing.height20,
                  Text(
                    "Supplier /Business Account",
                    style: AppTextStyle.titleMedium,
                  ),

                  AppSpacing.height20,
                  TextWithStaric(
                    firstText: AppLabelMobile.accountOwnerDetails,
                    secondText: "*",
                    textStyle: AppTextStyle.displaySmall,
                  ),
                  AppSpacing.height10,
                  Container(
                    decoration: customContainerDecoration(
                        borderColor: primaryColor, borderRadius: 6),
                    child: Padding(
                      padding: AppSpacing.paddingH20V10,
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomButton(
                              backgroundColor: white,
                              borderColor: primaryColor,
                              text: "EDIT",
                              onPressed: () {
                                VendorSessionController().vendorProfile =
                                    vendorProfile;
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const UpdateVendorProfileMob()));
                              },
                              textStyle: AppTextStyle.labelMedium
                                  .copyWith(color: primaryColor, fontSize: 10),
                            ),
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Image.asset(
                                AppImages.uploadUserImage,
                                height: 50,
                                width: 50,
                              ),
                              AppSpacing.width20,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ownerName,
                                      style: AppTextStyle.bodySmall
                                          .copyWith(color: primaryColor),
                                      maxLines: 2,
                                    ),
                                    Text(
                                      ownerEmail,
                                      style: AppTextStyle.bodySmall
                                          .copyWith(fontSize: 10),
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Name :",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Text(ownerName, style: AppTextStyle.bodySmall),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Email Address :",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              SizedBox(
                                  width: 125,
                                  child: Text(
                                    ownerEmail,
                                    style: AppTextStyle.bodySmall,
                                    maxLines: 2,
                                  )),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Phone Number :",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Text(ownerPhone, style: AppTextStyle.bodySmall),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  AppSpacing.height10,
                  Row(
                    children: [
                      Checkbox(
                        activeColor: primaryColor,
                        value: isNotOwner,
                        onChanged: (value) {},
                      ),
                      Expanded(
                        child: Text(
                          AppLabelMobile.iamNotOwner,
                          style: AppTextStyle.bodySmall,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),

                  /// ================== Account Owner Docs DETAILS =======================================
                  isNotOwner == true
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppSpacing.height20,
                            TextWithStaric(
                              firstText: "Account Owner’s Documents",
                              secondText: "*",
                              textStyle: AppTextStyle.displaySmall,
                            ),
                            const Padding(
                              padding: AppSpacing.paddingH10V10,
                              child: Divider(
                                color: appTheme,
                              ),
                            ),
                            accountOwnerEmirateIdFrontPath == ""
                                ? const SizedBox()
                                : Container(
                                    margin: const EdgeInsets.only(top: 10),
                                    width: double.infinity,
                                    decoration: customContainerDecoration(
                                        borderColor: primaryColor,
                                        borderRadius: 6),
                                    child: Padding(
                                      padding: AppSpacing.paddingH20V10,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            AppImages.uploadPdf,
                                            height: 40,
                                          ),
                                          AppSpacing.width20,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Driving Licence Front",
                                                style:
                                                    AppTextStyle.labelSmall12,
                                              ),
                                              Text(
                                                  "PDF, file size no more than 5MB",
                                                  style: AppTextStyle.bodySmall
                                                      .copyWith(
                                                    fontSize: 10,
                                                  )),
                                              AppSpacing.height10,
                                              Align(
                                                alignment:
                                                    Alignment.bottomRight,
                                                child: CustomButton(
                                                    height: 30,
                                                    width: 70,
                                                    text: "View",
                                                    borderColor: mintGreen,
                                                    backgroundColor: mintGreen,
                                                    borderRadius: 6,
                                                    textStyle: AppTextStyle
                                                        .labelMediumWhit17
                                                        .copyWith(
                                                            fontSize: 12,
                                                            color: white),
                                                    onPressed: () {
                                                      FilePreviewServiceDia
                                                          .previewFile(
                                                        context: context,
                                                        fileUrl:
                                                            accountOwnerEmirateIdFrontPath,
                                                        scaffoldMessenger:
                                                            ScaffoldMessenger
                                                                .of(context),
                                                      );
                                                    }),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                            accountOwnerEmirateIdBackPath == ""
                                ? const SizedBox()
                                : Container(
                                    margin: const EdgeInsets.only(top: 10),
                                    width: double.infinity,
                                    decoration: customContainerDecoration(
                                        borderColor: primaryColor,
                                        borderRadius: 6),
                                    child: Padding(
                                      padding: AppSpacing.paddingH20V10,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            AppImages.uploadPdf,
                                            height: 40,
                                          ),
                                          AppSpacing.width20,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Drving Licence Back",
                                                style:
                                                    AppTextStyle.labelSmall12,
                                              ),
                                              Text(
                                                  "PDF, file size no more than 5MB",
                                                  style: AppTextStyle.bodySmall
                                                      .copyWith(
                                                    fontSize: 10,
                                                  )),
                                              AppSpacing.height10,
                                              Align(
                                                alignment:
                                                    Alignment.bottomRight,
                                                child: CustomButton(
                                                    height: 30,
                                                    width: 70,
                                                    text: "View",
                                                    borderColor: mintGreen,
                                                    backgroundColor: mintGreen,
                                                    borderRadius: 6,
                                                    textStyle: AppTextStyle
                                                        .labelMediumWhit17
                                                        .copyWith(
                                                            fontSize: 12,
                                                            color: white),
                                                    onPressed: () {
                                                      FilePreviewServiceDia
                                                          .previewFile(
                                                        context: context,
                                                        fileUrl:
                                                            accountOwnerEmirateIdBackPath,
                                                        scaffoldMessenger:
                                                            ScaffoldMessenger
                                                                .of(context),
                                                      );
                                                    }),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                            bussinessOwnerEmirateIdPassportPath == ""
                                ? const SizedBox()
                                : Container(
                                    margin: const EdgeInsets.only(top: 10),
                                    width: double.infinity,
                                    decoration: customContainerDecoration(
                                        borderColor: primaryColor,
                                        borderRadius: 6),
                                    child: Padding(
                                      padding: AppSpacing.paddingH20V10,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            AppImages.uploadPdf,
                                            height: 40,
                                          ),
                                          AppSpacing.width20,
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Passport Image (Optional)",
                                                style:
                                                    AppTextStyle.labelSmall12,
                                              ),
                                              Text(
                                                  "PDF, file size no more than 5MB",
                                                  style: AppTextStyle.bodySmall
                                                      .copyWith(
                                                    fontSize: 10,
                                                  )),
                                              AppSpacing.height10,
                                              Align(
                                                alignment:
                                                    Alignment.bottomRight,
                                                child: CustomButton(
                                                    height: 30,
                                                    width: 70,
                                                    text: "View",
                                                    borderColor: mintGreen,
                                                    backgroundColor: mintGreen,
                                                    borderRadius: 6,
                                                    textStyle: AppTextStyle
                                                        .labelMediumWhit17
                                                        .copyWith(
                                                            fontSize: 12,
                                                            color: white),
                                                    onPressed: () {
                                                      FilePreviewServiceDia
                                                          .previewFile(
                                                        context: context,
                                                        fileUrl:
                                                            bussinessOwnerEmirateIdPassportPath,
                                                        scaffoldMessenger:
                                                            ScaffoldMessenger
                                                                .of(context),
                                                      );
                                                    }),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                          ],
                        )
                      : const SizedBox(),

                  /// ================== BUSSINESS OWNER DOCS =======================================
                  AppSpacing.height20,
                  TextWithStaric(
                    firstText: "Business Owner’s Documents",
                    secondText: "*",
                    textStyle: AppTextStyle.displaySmall,
                  ),
                  const Padding(
                    padding: AppSpacing.paddingH10V10,
                    child: Divider(
                      color: appTheme,
                    ),
                  ),
                  bussinessOwnerEmirateIdFrontPath == ""
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: double.infinity,
                          decoration: customContainerDecoration(
                              borderColor: primaryColor, borderRadius: 6),
                          child: Padding(
                            padding: AppSpacing.paddingH20V10,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                ),
                                AppSpacing.width20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Driving Licence Front",
                                      style: AppTextStyle.labelSmall12,
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    AppSpacing.height10,
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: CustomButton(
                                          height: 30,
                                          width: 70,
                                          text: "View",
                                          borderColor: mintGreen,
                                          backgroundColor: mintGreen,
                                          borderRadius: 6,
                                          textStyle: AppTextStyle
                                              .labelMediumWhit17
                                              .copyWith(
                                                  fontSize: 12, color: white),
                                          onPressed: () {
                                            FilePreviewServiceDia.previewFile(
                                              context: context,
                                              fileUrl:
                                                  bussinessOwnerEmirateIdFrontPath,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                            );
                                          }),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                  bussinessOwnerEmirateIdBackPath == ""
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: double.infinity,
                          decoration: customContainerDecoration(
                              borderColor: primaryColor, borderRadius: 6),
                          child: Padding(
                            padding: AppSpacing.paddingH20V10,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                ),
                                AppSpacing.width20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Driving Licence Back",
                                      style: AppTextStyle.labelSmall12,
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    AppSpacing.height10,
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: CustomButton(
                                          height: 30,
                                          width: 70,
                                          text: "View",
                                          borderColor: mintGreen,
                                          backgroundColor: mintGreen,
                                          borderRadius: 6,
                                          textStyle: AppTextStyle
                                              .labelMediumWhit17
                                              .copyWith(
                                                  fontSize: 12, color: white),
                                          onPressed: () {
                                            FilePreviewServiceDia.previewFile(
                                              context: context,
                                              fileUrl:
                                                  bussinessOwnerEmirateIdBackPath,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                            );
                                          }),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                  bussinessOwnerEmirateIdPassportPath == ""
                      ? const SizedBox()
                      : isNotOwner == true
                          ? const SizedBox()
                          : Container(
                              margin: const EdgeInsets.only(top: 10),
                              width: double.infinity,
                              decoration: customContainerDecoration(
                                  borderColor: primaryColor, borderRadius: 6),
                              child: Padding(
                                padding: AppSpacing.paddingH20V10,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppImages.uploadPdf,
                                      height: 40,
                                    ),
                                    AppSpacing.width20,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Passport Image (Optional)",
                                          style: AppTextStyle.labelSmall12,
                                        ),
                                        Text("PDF, file size no more than 5MB",
                                            style:
                                                AppTextStyle.bodySmall.copyWith(
                                              fontSize: 10,
                                            )),
                                        AppSpacing.height10,
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: CustomButton(
                                              height: 30,
                                              width: 70,
                                              text: "View",
                                              borderColor: mintGreen,
                                              backgroundColor: mintGreen,
                                              borderRadius: 6,
                                              textStyle: AppTextStyle
                                                  .labelMediumWhit17
                                                  .copyWith(
                                                      fontSize: 12,
                                                      color: white),
                                              onPressed: () {
                                                FilePreviewServiceDia
                                                    .previewFile(
                                                  context: context,
                                                  fileUrl:
                                                      bussinessOwnerEmirateIdPassportPath,
                                                  scaffoldMessenger:
                                                      ScaffoldMessenger.of(
                                                          context),
                                                );
                                              }),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),

                  ///  ===========  BUSSINESS DTAILE

                  AppSpacing.height10,
                  Container(
                    decoration: customContainerDecoration(
                        borderColor: primaryColor, borderRadius: 6),
                    child: Padding(
                      padding: AppSpacing.paddingH20V10,
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomButton(
                              backgroundColor: white,
                              borderColor: primaryColor,
                              text: "EDIT",
                              onPressed: () {
                                VendorSessionController().vendorProfile =
                                    vendorProfile;
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const UpdateVendorProfileMob()));
                              },
                              textStyle: AppTextStyle.labelMedium
                                  .copyWith(color: primaryColor, fontSize: 10),
                            ),
                          ),
                          Row(
                            children: [
                              bussinessProfileImg == ""
                                  ? Image.asset(
                                      AppImages.uploadUserImage,
                                      height: 50,
                                      width: 50,
                                    )
                                  : Container(
                                      height: 50,
                                      width: 50,
                                      decoration: customContainerDecoration(
                                          borderColor: primaryColor,
                                          borderRadius: 6),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.network(
                                          height: 50,
                                          width: 50,
                                          bussinessProfileImg,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                              AppSpacing.width20,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      vendorProfile?.businessName ?? "NA",
                                      style: AppTextStyle.bodySmall
                                          .copyWith(color: primaryColor),
                                      maxLines: 2,
                                    ),
                                    Text(
                                      vendorProfile?.officialEmail ?? "NA",
                                      style: AppTextStyle.bodySmall
                                          .copyWith(fontSize: 10),
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Bussiness Name :",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Expanded(
                                child: Text(vendorProfile?.businessName ?? "NA",
                                    style: AppTextStyle.bodySmall),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Email Address :",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Expanded(
                                child: Text(
                                    vendorProfile?.officialEmail ?? "NA",
                                    style: AppTextStyle.bodySmall),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Vendor Location",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Expanded(
                                child: Text(
                                  vendorProfile?.address ?? "NA",
                                  style: AppTextStyle.bodySmall,
                                  maxLines: 2,
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Country & Location",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Expanded(
                                child: Text(
                                  "${vendorProfile?.country ?? "NA"} ${vendorProfile?.location ?? "NA"}",
                                  style: AppTextStyle.bodySmall,
                                  maxLines: 2,
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Phone Number",
                                  style: AppTextStyle.montserratSemiBold13Reg),
                              AppSpacing.width10,
                              Text(vendorProfile?.officialPhone ?? "NA",
                                  style: AppTextStyle.bodySmall),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(
                      color: appTheme,
                    ),
                  ),

                  /// ================== BUSSINESS DOCS =======================================
                  AppSpacing.height20,
                  TextWithStaric(
                    firstText: "Business Documents",
                    secondText: "*",
                    textStyle: AppTextStyle.displaySmall,
                  ),
                  const Padding(
                    padding: AppSpacing.paddingH10V10,
                    child: Divider(
                      color: appTheme,
                    ),
                  ),
                  tradeLicenseDocPath == ""
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: double.infinity,
                          decoration: customContainerDecoration(
                              borderColor: primaryColor, borderRadius: 6),
                          child: Padding(
                            padding: AppSpacing.paddingH20V10,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                ),
                                AppSpacing.width20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Trade Licence Document",
                                      style: AppTextStyle.labelSmall12,
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    AppSpacing.height10,
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: CustomButton(
                                          height: 30,
                                          width: 70,
                                          text: "View",
                                          borderColor: mintGreen,
                                          backgroundColor: mintGreen,
                                          borderRadius: 6,
                                          textStyle: AppTextStyle
                                              .labelMediumWhit17
                                              .copyWith(
                                                  fontSize: 12, color: white),
                                          onPressed: () {
                                            FilePreviewServiceDia.previewFile(
                                              context: context,
                                              fileUrl: tradeLicenseDocPath,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                            );
                                          }),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                  taxRegDocPath == ""
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: double.infinity,
                          decoration: customContainerDecoration(
                              borderColor: primaryColor, borderRadius: 6),
                          child: Padding(
                            padding: AppSpacing.paddingH20V10,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                ),
                                AppSpacing.width20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Tax Registration Document",
                                      style: AppTextStyle.labelSmall12,
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    AppSpacing.height10,
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: CustomButton(
                                          height: 30,
                                          width: 70,
                                          text: "View",
                                          borderColor: mintGreen,
                                          backgroundColor: mintGreen,
                                          borderRadius: 6,
                                          textStyle: AppTextStyle
                                              .labelMediumWhit17
                                              .copyWith(
                                                  fontSize: 12, color: white),
                                          onPressed: () {
                                            FilePreviewServiceDia.previewFile(
                                              context: context,
                                              fileUrl: taxRegDocPath,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                            );
                                          }),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                  proofOfAddressPath == ""
                      ? const SizedBox()
                      : Container(
                          margin: const EdgeInsets.only(top: 10),
                          width: double.infinity,
                          decoration: customContainerDecoration(
                              borderColor: primaryColor, borderRadius: 6),
                          child: Padding(
                            padding: AppSpacing.paddingH20V10,
                            child: Row(
                              children: [
                                Image.asset(
                                  AppImages.uploadPdf,
                                  height: 40,
                                ),
                                AppSpacing.width20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Proof of Address",
                                      style: AppTextStyle.labelSmall12,
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    AppSpacing.height10,
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: CustomButton(
                                          height: 30,
                                          width: 70,
                                          text: "View",
                                          borderColor: mintGreen,
                                          backgroundColor: mintGreen,
                                          borderRadius: 6,
                                          textStyle: AppTextStyle
                                              .labelMediumWhit17
                                              .copyWith(
                                                  fontSize: 12, color: white),
                                          onPressed: () {
                                            FilePreviewServiceDia.previewFile(
                                              context: context,
                                              fileUrl: proofOfAddressPath,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                            );
                                          }),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),

                  AppSpacing.height20,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
