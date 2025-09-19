import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';

class GarageProfilesDetails extends StatefulWidget {
  const GarageProfilesDetails({super.key});

  @override
  State<GarageProfilesDetails> createState() => _GarageProfilesDetailsState();
}

class _GarageProfilesDetailsState extends State<GarageProfilesDetails> {
  TextEditingController bussineesNameController = TextEditingController();

  GarageEntity? activeGarage = SessionController().firstGarageProfile;
  AccountEntity? account = SessionController().accountProfile;
  String profileImage = "";
  String firsName = "";
  String lastName = "";
  String phone = "";
  String email = "";

  String? profilePath;
  String? proofOfLocationPath;
  String? registrationCertificatePath;

  String getFileDisplayName(String fileName) {
    if (fileName.startsWith(FileNameConvention.registrationCertificate)) {
      return 'Registration Certificate';
    } else if (fileName.startsWith(FileNameConvention.proofOfLocation)) {
      return 'Proof of Location';
    } else {
      return fileName; // fallback to original name if no match
    }
  }

  void fetchFilePaths() {
    if (activeGarage?.files != null) {
      for (var file in activeGarage!.files) {
        if (file.fileName.startsWith(FileNameConvention.bProfile)) {
          profilePath = file.filePath;
        } else if (file.fileName
            .startsWith(FileNameConvention.proofOfLocation)) {
          proofOfLocationPath = file.filePath;
        } else if (file.fileName
            .startsWith(FileNameConvention.registrationCertificate)) {
          registrationCertificatePath = file.filePath;
        }
      }
    }

    debugPrint("Bussiness Profile Path $profilePath");
    debugPrint("registration certificate Path $registrationCertificatePath");
    debugPrint("proof of  location Path $proofOfLocationPath");
  }

  void prinFileName(GarageEntity aa) {
    for (int i = 0; i < aa.files.length; i++) {
      debugPrint(aa.files[i].fileName);
    }
  }

  @override
  void initState() {
    super.initState();
    profileImage =
        MainBoxMixin.mainBox?.get(MainBoxKeys.normalUserProfileImage.name) ??
            "";
    firsName = MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "";
    lastName = MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "";
    phone = MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";
    email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    prinFileName(activeGarage!);
    fetchFilePaths();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BaseLayout(
          isSingleChildScrollView: true,
          firstFlex: 2,
          secondFlex: 3,
          topColor: mintGreen,
          bottomColor: white,
          child: Container(
            margin: AppSpacing.paddingH10V20,
            width: double.infinity,
            decoration:
                customContainerDecoration(borderColor: white, borderRadius: 12),
            child: Padding(
              padding: AppSpacing.paddingH10V8,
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
                    child: Text("Bussiness Profile",
                        style: AppTextStyle.titleMedium),
                  ),

                  AppSpacing.height20,
                  Row(
                    children: [
                      Text(
                        "Account Owner Details",
                        style: AppTextStyle.displaySmall,
                      ),
                      Text(
                        "*",
                        style:
                            AppTextStyle.displaySmall.copyWith(color: darkRed),
                      )
                    ],
                  ),
                  Divider(
                    color: appTheme.withOpacity(0.2),
                  ),
                  AppSpacing.height10,
                  Container(
                    width: double.infinity,
                    decoration: customContainerDecoration(
                        borderColor: primaryColor, borderRadius: 6),
                    child: Padding(
                      padding: AppSpacing.paddingH20V20,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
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
                                              errorWidget: (context, url,
                                                      error) =>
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
                              const Spacer(),
                              CustomButton(
                                  height: 30,
                                  width: 60,
                                  text: "Edit",
                                  borderColor: primaryColor,
                                  backgroundColor: transparent,
                                  borderRadius: 6,
                                  textStyle: AppTextStyle.labelMediumPrimary12,
                                  onPressed: () {
                                    context.pushNamed(
                                        Routes.updateNormalUserProfile.name);
                                  }),
                            ],
                          ),
                          AppSpacing.height20,
                          Row(
                            children: [
                              Text("Name : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text("$firsName  $lastName ",
                                    style: AppTextStyle
                                        .montserratSemiBold13RegReg),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Email : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(email,
                                    style: AppTextStyle
                                        .montserratSemiBold13RegReg),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Phone : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(phone,
                                    style: AppTextStyle
                                        .montserratSemiBold13RegReg),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),

                  /// ========================= BUSSINESS DETAILS
                  AppSpacing.height20,
                  Container(
                    width: double.infinity,
                    decoration: customContainerDecoration(
                        borderColor: primaryColor, borderRadius: 6),
                    child: Padding(
                      padding: AppSpacing.paddingH20V10,
                      child: Column(
                        children: [
                          AppSpacing.height10,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              profilePath == null
                                  ? Image.asset(
                                      AppImages.defaultImage,
                                      height: 50,
                                      width: 50,
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: CachedNetworkImage(
                                        imageUrl: profilePath ?? "",
                                        height: 50,
                                        width: 50,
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
                                          height: 50,
                                          width: 50,
                                        ),
                                      ),
                                    ),
                              const Spacer(),
                              CustomButton(
                                  height: 30,
                                  width: 60,
                                  text: "Edit",
                                  borderColor: primaryColor,
                                  backgroundColor: transparent,
                                  borderRadius: 6,
                                  textStyle: AppTextStyle.labelMediumPrimary12,
                                  onPressed: () {
                                    context.pushNamed(
                                        Routes.updateGarageProfileDetails.name);
                                  }),
                            ],
                          ),
                          AppSpacing.height20,
                          Row(
                            children: [
                              Text("Bussiness Name : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(
                                  activeGarage?.garageName ?? "NA",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Garage Location : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(
                                  activeGarage?.garageLocation ?? "NA",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Province : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(
                                  activeGarage?.country ?? "NA",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg,
                                ),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("City : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(
                                  activeGarage?.location ?? "NA",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg,
                                ),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Email : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(activeGarage?.garageEmail ?? "NA",
                                    style: AppTextStyle
                                        .montserratSemiBold13RegReg),
                              )
                            ],
                          ),
                          AppSpacing.height10,
                          Row(
                            children: [
                              Text("Phone : ",
                                  style:
                                      AppTextStyle.montserratSemiBold13RegReg),
                              AppSpacing.width20,
                              Expanded(
                                child: Text(activeGarage?.businessPhone ?? "NA",
                                    style: AppTextStyle
                                        .montserratSemiBold13RegReg),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// ============================  BUSSINESS DOCS

                  AppSpacing.height20,
                  Row(
                    children: [
                      Text(
                        "Bussiness Documents",
                        style: AppTextStyle.displaySmall,
                      ),
                      Text(
                        "*",
                        style:
                            AppTextStyle.displaySmall.copyWith(color: darkRed),
                      )
                    ],
                  ),
                  Divider(
                    color: appTheme.withOpacity(0.2),
                  ),

                  AppSpacing.height20,

                  registrationCertificatePath == null ||
                          registrationCertificatePath == ""
                      ? Container(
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
                                      "Registration Certificate",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    Text(
                                      "No File Available",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        )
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
                                      "Registration Certificate",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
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
                                                  registrationCertificatePath ??
                                                      "",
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
                  proofOfLocationPath == null || proofOfLocationPath == ""
                      ? Container(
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
                                      "Proof Of Location",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
                                    ),
                                    Text("PDF, file size no more than 5MB",
                                        style: AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        )),
                                    Text(
                                      "No File Available",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        )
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
                                      "Proof Of Location",
                                      style: AppTextStyle.labelSmall
                                          .copyWith(color: primaryColor),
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
                                                  proofOfLocationPath ?? "",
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
                        )
                ],
              ),
            ),
          )),
    );
  }
}
