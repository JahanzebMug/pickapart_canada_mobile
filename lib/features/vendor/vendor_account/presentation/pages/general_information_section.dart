import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/staric_with_text_widget.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

class UserGeneralInformation extends StatefulWidget {
  const UserGeneralInformation({
    super.key,
  });

  @override
  State<UserGeneralInformation> createState() => _UserGeneralInformationState();
}

class _UserGeneralInformationState extends State<UserGeneralInformation> {
  VendorProfileEntity? vendorProfile;
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  String accountOwnerPhone = "";
  String bussinessPhone = "";
  String ownerName = "";
  String ownerEmail = "";

  final TextEditingController userNameController = TextEditingController();

  final TextEditingController accountOwnerEmailController =
      TextEditingController();
  final TextEditingController accountOwnerPhoneController =
      TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  PlatformFile? userProfilePicture;

  Future<void> _pickAndShowImage({
    String? fileType,
    String? allowedExtensions,
  }) async {
    await _filePicker.pickFileMobile(fileType ?? "".trim(), context,
        fileExtension: allowedExtensions);

    setState(() {
      switch (fileType) {
        case FileTypeKeys.userProfilePicture:
          userProfilePicture = _filePicker.userProfilePicture;
          break;

        default:
          break;
      }
    });
  }

// =========================================
  @override
  void initState() {
    super.initState();

    userNameController.text =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

    accountOwnerEmailController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    accountOwnerPhoneController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    ownerEmail = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    ownerName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";
  }

  @override
  Widget build(BuildContext context) {
    String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    return BaseLayout(
        isSingleChildScrollView: true,
        firstFlex: 2,
        secondFlex: 3,
        topColor: mintGreen,
        bottomColor: mintGreen,
        child: Padding(
          padding: AppSpacing.paddingH10V40,
          child: Container(
            width: double.infinity,
            decoration: customContainerDecoration(
                borderRadius: 12, borderColor: primaryColor),
            child: Padding(
              padding: AppSpacing.paddingH20V10,
              child: Form(
                key: formKey,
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
                        Text(
                          "Back",
                          style: AppTextStyle.labelSmall
                              .copyWith(color: blackTextColor),
                        ),
                      ],
                    ),

                    //  ============== ACCOUNT OWNER DETAILS
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        userProfilePicture == null
                            ? GestureDetector(
                                onTap: () {
                                  _pickAndShowImage(
                                      // context: context,
                                      fileType:
                                          FileTypeKeys.userProfilePicture);
                                },
                                child: Image.asset(
                                  AppImages.uploadUserImage,
                                  height: 50,
                                  width: 50,
                                ),
                              )
                            : GestureDetector(
                                onTap: () {
                                  _pickAndShowImage(
                                      // context: context,
                                      fileType:
                                          FileTypeKeys.userProfilePicture);
                                },
                                child: Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: primaryColor)),
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(
                                        File(userProfilePicture!.path ?? ""),
                                        fit: BoxFit.cover,
                                      )),
                                ),
                              ),
                        AppSpacing.width20,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ownerName,
                              style: AppTextStyle.bodySmall
                                  .copyWith(color: blackTextColor),
                            ),
                            SizedBox(
                              width: 200,
                              child: Text(
                                email ?? "client@qualityparts.ae",
                                style: AppTextStyle.bodySmall
                                    .copyWith(fontSize: 10),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    AppSpacing.height20,
                    TextWithStaric(
                      firstText: AppLabelMobile.accountOwnerDetails,
                      secondText: "*",
                      textStyle: AppTextStyle.displaySmall,
                    ),
                    AppSpacing.height10,
                    const Divider(),
                    AppSpacing.height10,
                    Text(
                      "Full Name",
                      style: AppTextStyle.bodySmall,
                    ),
                    AppSpacing.height10,
                    CustomTextField(
                      isEditable: false,
                      controller: userNameController,
                      hintText: "John Doe",
                      validator: ValidationHelpers().emptyStringValidator,
                    ),

                    AppSpacing.height20,
                    Text(
                      AppLabelMobile.email,
                      style: AppTextStyle.bodySmall,
                    ),
                    AppSpacing.height10,
                    CustomTextField(
                      isEditable: false,
                      hintText: "myemail@gmail.com",
                      validator: ValidationHelpers().emptyStringValidator,
                      controller: accountOwnerEmailController,
                    ),
                    AppSpacing.height20,
                    Text(
                      AppLabelMobile.phoneNumber,
                      style: AppTextStyle.bodySmall,
                    ),
                    AppSpacing.height10,

                    CustomTextField(
                      isEditable: false,
                      controller: accountOwnerPhoneController,
                      hintText: "+971 000 000 000",
                      validator: ValidationHelpers().emptyStringValidator,
                    ),

                    AppSpacing.height20,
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
        ));
  }
}
