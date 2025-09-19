// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/staric_with_text_widget.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

class UpdateNormalUserProfile extends StatefulWidget {
  const UpdateNormalUserProfile({
    super.key,
  });

  @override
  State<UpdateNormalUserProfile> createState() =>
      _UpdateNormalUserProfileState();
}

class _UpdateNormalUserProfileState extends State<UpdateNormalUserProfile> {
  String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";
  String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
  String profileImage = "";
  VendorProfileEntity? vendorProfile;
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  String accountOwnerPhone = "";
  String bussinessPhone = "";
  String ownerName = "";
  String ownerEmail = "";

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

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

    firstNameController.text =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ";
    lastNameController.text =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

    accountOwnerEmailController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    accountOwnerPhoneController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    ownerEmail = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    ownerName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

    profileImage =
        MainBoxMixin.mainBox?.get(MainBoxKeys.normalUserProfileImage.name) ??
            "";

    debugPrint("profileImage: $profileImage");

    if (!accountOwnerPhoneController.text.startsWith('+1')) {
      accountOwnerPhoneController.text = '+1';
    }

    accountOwnerPhoneController.addListener(() {
      final text = accountOwnerPhoneController.text;

      // Enforce +1 at the beginning
      if (!text.startsWith('+1')) {
        accountOwnerPhoneController.text = '+1';
        accountOwnerPhoneController.selection = TextSelection.fromPosition(
          TextPosition(offset: accountOwnerPhoneController.text.length),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
        isSingleChildScrollView: true,
        firstFlex: 2,
        secondFlex: 3,
        topColor: mintGreen,
        bottomColor: mintGreen,
        child: Padding(
          padding: AppSpacing.paddingH10V40,
          child: BlocConsumer<UserProfileBloc, UserProfileState>(
            listener: (context, state) async {
              if (state is UpdateNormalUserProfileFailure) {
                if (mounted) {
                  showMessageDialog(context, state.error, isError: true);
                }
              } else if (state is SaveNormalUserImageDataSuccess) {
                if (mounted) {
                  if (mounted) Navigator.of(context).pop();
                }
              } else if (state is SaveGarageImageDataFailure) {
                if (mounted) {
                  showMessageDialog(context, state.error, isError: true);
                }
              }
            },
            builder: (context, state) {
              bool loadinb = state is UpdateNormalUserProfileLoading ||
                  state is SaveNormalUserImageDataLoading;
              return Container(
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
                                    height: 20,
                                    width: 20,
                                    color: blackTextColor)),
                            Text(
                              "Back",
                              style: AppTextStyle.labelSmall
                                  .copyWith(color: blackTextColor),
                            ),
                          ],
                        ),

                        AppSpacing.height30,

                        //  ============== ACCOUNT OWNER DETAILS
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                _pickAndShowImage(
                                    fileType: FileTypeKeys.userProfilePicture);
                              },
                              child: Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: primaryColor),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: _buildProfileImageWidget(),
                                ),
                              ),
                            ),

                            // userProfilePicture == null || profileImage == ""
                            //     ? GestureDetector(
                            //         onTap: () {
                            //           _pickAndShowImage(
                            //               // context: context,
                            //               fileType:
                            //                   FileTypeKeys.userProfilePicture);
                            //         },
                            //         child: Image.asset(
                            //           AppImages.uploadUserImage,
                            //           height: 50,
                            //           width: 50,
                            //         ),
                            //       )
                            //     : GestureDetector(
                            //         onTap: () {
                            //           _pickAndShowImage(
                            //               // context: context,
                            //               fileType:
                            //                   FileTypeKeys.userProfilePicture);
                            //         },
                            //         child: Container(
                            //           height: 60,
                            //           width: 60,
                            //           decoration: BoxDecoration(
                            //               borderRadius:
                            //                   BorderRadius.circular(8),
                            //               border:
                            //                   Border.all(color: primaryColor)),
                            //           child: ClipRRect(
                            //               borderRadius:
                            //                   BorderRadius.circular(8),
                            //               child: Image.file(
                            //                 File(
                            //                     userProfilePicture!.path ?? ""),
                            //                 fit: BoxFit.cover,
                            //               )),
                            //         ),
                            //       ),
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
                          "First Name",
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomTextField(
                          controller: firstNameController,
                          hintText: "John Doe",
                          validator: ValidationHelpers().emptyStringValidator,
                        ),
                        AppSpacing.height20,

                        Text(
                          "Last Name",
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomTextField(
                          controller: lastNameController,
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
                          controller: accountOwnerPhoneController,
                          hintText: "+1 000 000 000",
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null ||
                                value.trim().length <= 2 ||
                                value == '+1') {
                              return "Phone number required";
                            }
                            return null;
                          },
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(
                                12), // +1 plus 10 digits
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\+1\d{0,10}$')),
                          ],
                        ),

                        // CustomTextField(
                        //   controller: accountOwnerPhoneController,
                        //   hintText: "+1 000 000 000",
                        //   validator: ValidationHelpers().emptyStringValidator,
                        //   inputFormatters: [
                        //     LengthLimitingTextInputFormatter(10),
                        //     FilteringTextInputFormatter.digitsOnly,
                        //   ],
                        // ),

                        AppSpacing.height20,
                        CustomButton(
                          isLoading: loadinb,
                          height: 50,
                          width: double.infinity,
                          text: "Update Profile",
                          borderColor: primaryColor,
                          backgroundColor: primaryColor,
                          borderRadius: 12,
                          textStyle: AppTextStyle.labelMediumWhit17
                              .copyWith(fontSize: 12),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context
                                  .read<UserProfileBloc>()
                                  .add(UpdateNormalUserProfileEvent(
                                      accId: accId,
                                      firstName: firstNameController.text,
                                      lastName: lastNameController.text,
                                      email: accountOwnerEmailController.text,
                                      phone: accountOwnerPhoneController.text,
                                      protocolTime: DateTime.now(),
                                      userProfileImage: userProfilePicture,
                                      protocolType: "STR",

                                      ///===========optional
                                      proofOfLocationExpiry: "",
                                      registrationCertificateExpiry: ""));
                            }
                          },
                        ),
                        AppSpacing.height20,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ));
  }

  Widget _buildProfileImageWidget() {
    if (userProfilePicture != null && userProfilePicture!.path != null) {
      return Image.file(
        File(userProfilePicture!.path!),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Image.asset(AppImages.uploadUserImage, fit: BoxFit.cover),
      );
    } else if (profileImage.isNotEmpty) {
      return Container(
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
            valueListenable: SessionController().normalUserProfileImageNotifier,
            builder: (context, imageUrl, child) {
              return imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: SpinKitCircle(
                          color: primaryColor,
                          size: 20,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          Image.asset(AppImages.userImg, fit: BoxFit.cover),
                    )
                  : Image.asset(AppImages.defaultImage, fit: BoxFit.cover);
            },
          ),
        ),
      );
    } else {
      return Image.asset(
        AppImages.uploadUserImage,
        fit: BoxFit.cover,
      );
    }
  }
}
