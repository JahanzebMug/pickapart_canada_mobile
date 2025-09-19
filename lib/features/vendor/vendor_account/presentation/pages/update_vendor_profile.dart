// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/constant/common_strings.dart';
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/helper/user_profile_validator.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_viewer/file_viewer_mobile.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/dotted_file_uploader_mobile.dart';
import 'package:picksapart/core/widgets/common/passward_strength_ins.dart';
import 'package:picksapart/core/widgets/common/reuseable_dropdown.dart';
import 'package:picksapart/core/widgets/common/staric_with_text_widget.dart';
import 'package:picksapart/core/widgets/google_map_screen.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/features/common/user-profile/presentation/widgets/google_map_location_search.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateVendorProfileMob extends StatefulWidget {
  const UpdateVendorProfileMob({
    super.key,
  });

  @override
  State<UpdateVendorProfileMob> createState() => _UpdateVendorProfileMobState();
}

class _UpdateVendorProfileMobState extends State<UpdateVendorProfileMob> {
  VendorProfileEntity? vendorProfile;
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  String accountOwnerPhone = "";
  String bussinessPhone = "";
  bool isOwner = false;
  bool isNotOwner = false;
  String ownerName = "";
  String ownerEmail = "";

  bool authorizedAgreement = false;
  bool termAndCondition = false;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController accountOwnerEmailController =
      TextEditingController();

  final TextEditingController statePositionRelationController =
      TextEditingController();

  final TextEditingController bussineesNameController = TextEditingController();
  final TextEditingController officeBuildingController =
      TextEditingController();
  final TextEditingController bussinessEmailAddressController =
      TextEditingController();
  final TextEditingController ownerFullNameController = TextEditingController();
  final TextEditingController ownerIdNumberController = TextEditingController();
  final TextEditingController accountOwnerPhoneController =
      TextEditingController();

  final TextEditingController bussinessPhoneController =
      TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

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

//================================= SELECT DATE DATE===============================
  Future<void> selectExpiryDate(BuildContext context, DateTime? selectedDate,
      Function(DateTime?) onDateSelected) async {
    DateTime initialDate = selectedDate ?? DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime.now().add(const Duration(days: 365 * 5));

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: appTheme,
            textTheme: TextTheme(
                titleLarge: AppTextStyle.titleSmall.copyWith(color: appTheme)),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      onDateSelected(pickedDate);
    }
  }

//================================= FORMATE DATE===============================
  String formatDate(DateTime? date) {
    if (date == null) {
      return "dd/MM/yyyy";
    } else {
      return DateFormat('dd/MM/yyyy').format(date);
    }
  }

  //================================================================

  String? accountOwnerCountryCode = "";
  String? bussinessCountryCode = "";
  String? accountOwnerflage;
  String? bussinessflage;

  //================================================================

  PlatformFile? emiratesIdFrontFileAccountOwner;
  PlatformFile? emiratesIdBackFileAccountOwner;
  PlatformFile? passportFileAccountOwner;
  PlatformFile? emiratesIdFrontFileBusinessOwner;
  PlatformFile? emiratesIdBackFileBusinessOwner;
  PlatformFile? passportFileBusinessOwner;
  PlatformFile? tradeLicenseFileBusinessOwner;
  PlatformFile? taxRegistrationFileBusinessOwner;
  PlatformFile? proofOfAddressFileBusinessOwner;
  PlatformFile? userProfilePicture;
  PlatformFile? bussinessLogo;

  Future<void> _pickAndShowImage({
    String? fileType,
    String? allowedExtensions,
  }) async {
    await _filePicker.pickFileMobile(fileType ?? "".trim(), context,
        fileExtension: allowedExtensions);

    setState(() {
      switch (fileType) {
        case FileTypeKeys.emiratesIdFrontFileAccountOwner:
          emiratesIdFrontFileAccountOwner =
              _filePicker.emiratesIdFrontFileAccountOwner;
          break;
        case FileTypeKeys.emiratesIdBackFileAccountOwner:
          emiratesIdBackFileAccountOwner =
              _filePicker.emiratesIdBackFileAccountOwner;
          break;
        case FileTypeKeys.passportFileAccountOwner:
          passportFileAccountOwner = _filePicker.passportFileAccountOwner;
          break;
        case FileTypeKeys.emiratesIdFrontFileBusinessOwner:
          emiratesIdFrontFileBusinessOwner =
              _filePicker.emiratesIdFrontFileBusinessOwner;
          break;
        case FileTypeKeys.emiratesIdBackFileBusinessOwner:
          emiratesIdBackFileBusinessOwner =
              _filePicker.emiratesIdBackFileBusinessOwner;
          break;
        case FileTypeKeys.passportFileBusinessOwner:
          passportFileBusinessOwner = _filePicker.passportFileBusinessOwner;
          break;
        case FileTypeKeys.tradeLicenseFileBusinessOwner:
          tradeLicenseFileBusinessOwner =
              _filePicker.tradeLicenseFileBusinessOwner;
          break;
        case FileTypeKeys.taxRegistrationFileBusinessOwner:
          taxRegistrationFileBusinessOwner =
              _filePicker.taxRegistrationFileBusinessOwner;
          break;
        case FileTypeKeys.proofOfAddressFileBusinessOwner:
          proofOfAddressFileBusinessOwner =
              _filePicker.proofOfAddressFileBusinessOwner;
          break;
        case FileTypeKeys.userProfilePicture:
          userProfilePicture = _filePicker.userProfilePicture;
          break;
        case FileTypeKeys.bussinessLogo:
          bussinessLogo = _filePicker.businessLogo;
          break;

        default:
          break;
      }
    });
  }

  //============ google map
  void _openMap() async {
    final String? pickedLocation = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MapScreen()),
    );

    if (pickedLocation != null) {
      setState(() {
        officeBuildingController.text = pickedLocation;
      });
    }
  }

// =========================================
  @override
  void initState() {
    super.initState();
    vendorProfile = VendorSessionController().vendorProfile;
    accountOwnerflage = '🇦';
    bussinessflage = '🇦';
    accountOwnerCountryCode = '+1';
    bussinessCountryCode = '+1';

    // =================== OWNER DATA
    firstNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "";
    lastNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "";
    accountOwnerEmailController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    accountOwnerPhoneController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    ownerEmail = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    ownerName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";

    ///  Profile DATA

    officeBuildingController.text = vendorProfile?.address ?? "";
    bussinessEmailAddressController.text = vendorProfile?.officialEmail ?? "";
    bussineesNameController.text = vendorProfile?.businessName ?? "";
    statePositionRelationController.text = vendorProfile?.statePosition ?? "";
    ownerFullNameController.text = vendorProfile?.ownerIdFullName ?? "";
    ownerIdNumberController.text = vendorProfile?.ownerIdNumber ?? "";

    // =========== REMOVING UAE COUNTRY CODE FROM PHONE
    String? businessPhone = vendorProfile?.officialPhone ?? "";
    if (businessPhone.startsWith("+1")) {
      businessPhone = businessPhone.substring(1);
    }

    bussinessPhoneController.text = businessPhone;

    isNotOwner = vendorProfile?.iAdmitNotOwner == 1 ? true : false;
    isOwner = vendorProfile?.isOwner == 1 ? true : false;

    debugPrint("IS OWNER VALUE $isOwner");
    debugPrint("IS NOT OWNER VALUE $isNotOwner");

    // =========== REMOVING UAE COUNTRY CODE FROM PHONE
    String? businessPhoneNum = vendorProfile?.officialPhone ?? "";
    if (businessPhone.startsWith("+1")) {
      businessPhone = businessPhoneNum.substring(1);
    }

    bussinessPhoneController.text = businessPhone;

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
  }

  @override
  Widget build(BuildContext context) {
    String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    return BlocConsumer<UserProfileBloc, UserProfileState>(
      listener: (context, state) {
        if (state is SaveVendorProfileDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveVendorProfileImageDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveVendorProfileImageDataSuccess) {
          // showMessageDialog(
          //     context, state.profileFileDataResponse.message ?? "");
          context.pushNamed(Routes.vendorDashboardMain.name);
        }
      },
      builder: (context, state) {
        bool isButtonLoading = state is SaveVendorProfileDataLoading ||
            state is SaveVendorProfileImageDataLoading;

        List<String> availableCommunitise = [];
        String location = 'Select Province';
        String community = 'Select City';

        // If the state is ProfileDropdownState, update the location and community
        if (state is UserProfileDataState) {
          location = state.location;
          community = state.community;
          availableCommunitise = state.availableCommunitise ?? [];
          isOwner = state.isOwner;
          isNotOwner = state.isNotOwner;
          authorizedAgreement = state.authrizedCheckbox;
          termAndCondition = state.termsAndConditionsCheckbox;

          //    availableCommunitise = state.availableCommunitise ?? [];
        }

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

                        AppSpacing.height10,
                        Center(
                          child: Text(
                            "Update a Supplier /Business\nAccount",
                            style: AppTextStyle.titleMedium,
                          ),
                        ),

                        AppSpacing.height20,
                        //  ============== ACCOUNT OWNER DETAILS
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
                                            errorWidget:
                                                (context, url, error) =>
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
                          AppLabelMobile.firstName,
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomTextField(
                          isEditable: false,
                          controller: firstNameController,
                          hintText: "John Doe",
                          validator: ValidationHelpers().emptyStringValidator,
                        ),

                        AppSpacing.height10,
                        Text(
                          AppLabelMobile.lastName,
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomTextField(
                          isEditable: false,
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
                          isEditable: false,
                          controller: accountOwnerPhoneController,
                          hintText: "+971 000 000 000",
                          validator: ValidationHelpers().emptyStringValidator,
                        ),

                        Row(
                          children: [
                            Checkbox(
                              activeColor: primaryColor,
                              value: isOwner,
                              onChanged: (value) {
                                context
                                    .read<UserProfileBloc>()
                                    .add(OwnerCheckboxToggled(value ?? false));
                              },
                            ),
                            Expanded(
                              child: Text(
                                AppLabelMobile.iamOwner,
                                style: AppTextStyle.bodySmall,
                                softWrap: true,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Checkbox(
                              activeColor: primaryColor,
                              value: isNotOwner,
                              onChanged: (value) {
                                context.read<UserProfileBloc>().add(
                                    NotOwnerCheckboxToggled(value ?? false));
                              },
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

                        //// =======================   SHOW IF HE IS NOT ACCOUT OWNER

                        if (isNotOwner)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppSpacing.height40,
                              Text(
                                AppLabelMobile.stateOrRelation,
                                style: AppTextStyle.bodySmall,
                                softWrap: true,
                              ),
                              AppSpacing.height10,
                              CustomTextField(
                                hintText:
                                    AppLabelMobile.enterRelationShipWithOwner,
                                validator:
                                    ValidationHelpers().emptyStringValidator,
                                controller: statePositionRelationController,
                              ),
                              AppSpacing.height10,
                              Text(
                                AppLabelMobile.egRelation,
                                style: AppTextStyle.bodySmall,
                                softWrap: true,
                              ),

                              //// =======================   ACCOUNT OWNER DOC

                              const Padding(
                                padding: AppSpacing.paddingV20,
                                child: Divider(
                                  color: appTheme,
                                ),
                              ),

                              Text(
                                AppLabelMobile.accountOwnerDocuments,
                                style: AppTextStyle.displaySmall,
                              ),
                              AppSpacing.height10,

                              DottedBorderFileUploaderMobile(
                                title: "Passport Document Photo",
                                subtitle: (passportFileBusinessOwner == null &&
                                        bussinessOwnerEmirateIdPassportPath
                                            .isEmpty)
                                    ? AppLabelMobile.fileUploadFormats
                                    : "Upload Completed",
                                icon: AppImages.upload,
                                isFileUploaded:
                                    (passportFileBusinessOwner != null ||
                                        bussinessOwnerEmirateIdPassportPath
                                            .isNotEmpty),
                                buttonText:
                                    (passportFileBusinessOwner == null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                buttonBorderColor:
                                    (passportFileBusinessOwner == null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? appTheme
                                        : mintGreen,
                                buttonColor:
                                    (passportFileBusinessOwner == null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? white
                                        : mintGreen,
                                titleTextStyle:
                                    (passportFileBusinessOwner == null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                subtitleTextStyle: AppTextStyle.bodySmall
                                    .copyWith(fontSize: 10),
                                buttonTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                  color: (passportFileBusinessOwner == null &&
                                          bussinessOwnerEmirateIdPassportPath
                                              .isEmpty)
                                      ? appTheme
                                      : white,
                                ),
                                onButtonPressed: () {
                                  if (passportFileBusinessOwner != null) {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: passportFileBusinessOwner,
                                    );
                                  } else if (bussinessOwnerEmirateIdPassportPath
                                      .isNotEmpty) {
                                    FilePreviewServiceDia.previewFile(
                                      context: context,
                                      fileUrl:
                                          bussinessOwnerEmirateIdPassportPath,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                    );
                                  }
                                },
                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                    fileType:
                                        FileTypeKeys.passportFileBusinessOwner,
                                    allowedExtensions: "pdf",
                                  );
                                },
                                onPickDateOnpressed: () {
                                  selectExpiryDate(
                                    context,
                                    passportExpiryBusinessOwner,
                                    (selectedDate) {
                                      setState(() {
                                        passportExpiryBusinessOwner =
                                            selectedDate;
                                      });
                                    },
                                  );
                                },
                                pickedExpiryDate:
                                    formatDate(passportExpiryBusinessOwner),
                              ),

                              AppSpacing.height10,
                              DottedBorderFileUploaderMobile(
                                title: "Driving Licence Front",
                                subtitle: (emiratesIdFrontFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdFrontPath.isEmpty)
                                    ? AppLabelMobile.fileUploadFormats
                                    : "Upload Completed",
                                icon: AppImages.upload,
                                isFileUploaded:
                                    (emiratesIdFrontFileAccountOwner != null ||
                                        accountOwnerEmirateIdFrontPath
                                            .isNotEmpty),
                                buttonText: (emiratesIdFrontFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdFrontPath.isEmpty)
                                    ? AppLabelMobile.selectFile
                                    : AppLabelMobile.view,
                                buttonBorderColor:
                                    (emiratesIdFrontFileAccountOwner == null &&
                                            accountOwnerEmirateIdFrontPath
                                                .isEmpty)
                                        ? appTheme
                                        : mintGreen,
                                buttonColor: (emiratesIdFrontFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdFrontPath.isEmpty)
                                    ? white
                                    : mintGreen,
                                buttonTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                  color: (emiratesIdFrontFileAccountOwner ==
                                              null &&
                                          accountOwnerEmirateIdFrontPath
                                              .isEmpty)
                                      ? appTheme
                                      : white,
                                ),
                                titleTextStyle:
                                    (emiratesIdFrontFileAccountOwner == null &&
                                            accountOwnerEmirateIdFrontPath
                                                .isEmpty)
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                onButtonPressed: () {
                                  if (emiratesIdFrontFileAccountOwner != null) {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: emiratesIdFrontFileAccountOwner,
                                    );
                                  } else if (emiratesIdFrontFileAccountOwner ==
                                      null) {
                                    _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .emiratesIdFrontFileAccountOwner,
                                    );
                                  } else if (accountOwnerEmirateIdFrontPath
                                      .isNotEmpty) {
                                    FilePreviewServiceDia.previewFile(
                                      context: context,
                                      fileUrl: accountOwnerEmirateIdFrontPath,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                    );
                                  }
                                },
                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .emiratesIdFrontFileAccountOwner,
                                      allowedExtensions: "pdf");
                                },
                                onPickDateOnpressed: () {
                                  selectExpiryDate(
                                    context,
                                    emiratesIdFrontExpiryAccountOwner,
                                    (selectedDate) {
                                      setState(() {
                                        emiratesIdFrontExpiryAccountOwner =
                                            selectedDate;
                                      });
                                    },
                                  );
                                },
                                pickedExpiryDate: formatDate(
                                    emiratesIdFrontExpiryAccountOwner),
                              ),

                              AppSpacing.height10,
                              DottedBorderFileUploaderMobile(
                                title: "Driving Licence Back",
                                subtitle: (emiratesIdBackFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdBackPath.isEmpty)
                                    ? AppLabelMobile.fileUploadFormats
                                    : "Upload Completed",
                                icon: AppImages.upload,
                                isFileUploaded:
                                    (emiratesIdBackFileAccountOwner != null ||
                                        accountOwnerEmirateIdBackPath
                                            .isNotEmpty),
                                buttonText: (emiratesIdBackFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdBackPath.isEmpty)
                                    ? AppLabelMobile.selectFile
                                    : AppLabelMobile.view,
                                buttonBorderColor:
                                    (emiratesIdBackFileAccountOwner == null &&
                                            accountOwnerEmirateIdBackPath
                                                .isEmpty)
                                        ? appTheme
                                        : mintGreen,
                                buttonColor: (emiratesIdBackFileAccountOwner ==
                                            null &&
                                        accountOwnerEmirateIdBackPath.isEmpty)
                                    ? white
                                    : mintGreen,
                                buttonTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                  color: (emiratesIdBackFileAccountOwner ==
                                              null &&
                                          accountOwnerEmirateIdBackPath.isEmpty)
                                      ? appTheme
                                      : white,
                                ),
                                titleTextStyle:
                                    (emiratesIdBackFileAccountOwner == null &&
                                            accountOwnerEmirateIdBackPath
                                                .isEmpty)
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                onButtonPressed: () {
                                  if (emiratesIdBackFileAccountOwner != null) {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: emiratesIdBackFileAccountOwner,
                                    );
                                  } else if (emiratesIdBackFileAccountOwner ==
                                      null) {
                                    _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .emiratesIdBackFileAccountOwner,
                                    );
                                  } else if (accountOwnerEmirateIdBackPath
                                      .isNotEmpty) {
                                    FilePreviewServiceDia.previewFile(
                                      context: context,
                                      fileUrl: accountOwnerEmirateIdBackPath,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                    );
                                  }
                                },
                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .emiratesIdBackFileAccountOwner,
                                      allowedExtensions: "pdf");
                                },
                                showDate: false,
                              ),
                            ],
                          ),

                        // =======================   Bussiness Details
                        AppSpacing.height40,
                        TextWithStaric(
                          firstText: AppLabelMobile.bussinessDetails,
                          secondText: "*",
                          textStyle: AppTextStyle.displaySmall,
                        ),
                        AppSpacing.height10,
                        const Divider(
                          color: appTheme,
                        ),

                        AppSpacing.height20,

                        Text(
                          AppLabelMobile.onlyBussinessDetailsWillAppear,
                          style: AppTextStyle.displaySmall
                              .copyWith(color: dangerColor),
                        ),

                        AppSpacing.height20,

                        Row(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                _pickAndShowImage(
                                    fileType: FileTypeKeys.bussinessLogo);
                              },
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: primaryColor),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: bussinessLogo != null
                                      ? Image.file(
                                          File(bussinessLogo!.path ?? ""),
                                          fit: BoxFit.cover,
                                        )
                                      : (bussinessProfileImg.isNotEmpty
                                          ? Image.network(
                                              bussinessProfileImg,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Image.asset(
                                                AppImages.uploadUserImage,
                                                height: 40,
                                                width: 40,
                                              ),
                                            )
                                          : Image.asset(
                                              AppImages.uploadUserImage,
                                              height: 40,
                                              width: 40,
                                            )),
                                ),
                              ),
                            ),
                            AppSpacing.width20,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLabelMobile.uploadBussinessPhoto,
                                  style: AppTextStyle.bodySmall,
                                ),
                                SizedBox(
                                  width: 200,
                                  child: Text(
                                    AppLabelMobile.fileUploadFormats,
                                    style: AppTextStyle.bodySmall
                                        .copyWith(fontSize: 10),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),

                        AppSpacing.height40,

                        Text(
                          AppLabelMobile.businessName,
                          style: AppTextStyle.bodySmall,
                        ),

                        AppSpacing.height10,
                        CustomTextField(
                          hintText: "Bussiness Name",
                          validator: ValidationHelpers().emptyStringValidator,
                          controller: bussineesNameController,
                        ),

                        AppSpacing.height20,
                        Text(
                          AppLabelMobile.officeBuilding,
                          style: AppTextStyle.bodySmall,
                        ),

                        AppSpacing.height10,

                        LocationSearchField(
                          controller: officeBuildingController,
                          onTap: () {
                            _openMap();
                          },
                        ),

                        AppSpacing.height20,

                        Text(
                          "Province",
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,

                        CustomDropdown<String>(
                          // Only two countries are shown now.
                          items: const [
                            'Select Province',
                            'Alberta',
                            'British Columbia',
                            'Manitoba',
                            'New Brunswick',
                            'Newfoundland and Labrador',
                            'Nova Scotia',
                            'Ontario',
                            'Prince Edward Island',
                            'Quebec',
                            'Saskatchewan',
                            'Northwest Territories',
                            'Nunavut',
                            'Yukon',
                          ],

                          // `location` holds the selected country value in your state.
                          selectedValue: location == 'Select Province'
                              ? 'Select Province'
                              : location,
                          borderColor: primaryColor.withOpacity(0.3),
                          label: "",
                          hasLabel: false,
                          onChanged: (String? value) {
                            if (value != null && value != 'Select Province') {
                              // Trigger the bloc event for changing the country.
                              context
                                  .read<UserProfileBloc>()
                                  .add(LocationChanged(value));
                            }
                          },
                        ),

                        AppSpacing.height20,

                        Text(
                          "City",
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomDropdown<String>(
                          // If no communities available, show a fallback message.
                          items: availableCommunitise.isEmpty
                              ? ['Select City', 'No City Available']
                              : ['Select City', ...availableCommunitise],
                          selectedValue: community == 'Select City'
                              ? 'Select City'
                              : community,
                          borderColor: primaryColor.withOpacity(0.3),
                          label: "",
                          hasLabel: false,
                          onChanged: (String? value) {
                            if (value != null && value != 'Select City') {
                              context
                                  .read<UserProfileBloc>()
                                  .add(CommunityChanged(value));
                            }
                          },
                        ),

                        ////=============== ================= CONTACT DETAILS
                        AppSpacing.height40,
                        TextWithStaric(
                          firstText: AppLabelMobile.contactDetails,
                          secondText: "*",
                          textStyle: AppTextStyle.displaySmall,
                        ),

                        AppSpacing.height10,
                        const Divider(
                          color: appTheme,
                        ),

                        AppSpacing.height20,

                        Text(
                          AppLabelMobile.email,
                          style: AppTextStyle.bodySmall,
                        ),

                        AppSpacing.height10,
                        CustomTextField(
                          hintText: AppLabelMobile.enterEmailAdd,
                          validator: ValidationHelpers().emptyStringValidator,
                          controller: bussinessEmailAddressController,
                        ),

                        AppSpacing.height20,
                        Text(
                          AppLabelMobile.phoneNumber,
                          style: AppTextStyle.bodySmall,
                        ),
                        AppSpacing.height10,
                        CustomTextField(
                          controller: bussinessPhoneController,
                          hintText: "(00) (000) (0000)",
                          prefixText: "$bussinessCountryCode",
                          validator: ValidationHelpers().emptyStringValidator,
                          onChanged: (v) {
                            bussinessPhone = v;
                          },
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(10),
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          keyboardType: TextInputType.phone,
                        ),

                        ////////  ================ OWNER DETAILS
                        if (isNotOwner)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppSpacing.height40,
                              TextWithStaric(
                                firstText: AppLabelMobile.ownerDetails,
                                secondText: "*",
                                textStyle: AppTextStyle.displaySmall,
                              ),
                              AppSpacing.height10,
                              const Divider(
                                color: appTheme,
                              ),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.directorName,
                                style: AppTextStyle.bodySmall,
                              ),
                              AppSpacing.height10,
                              CustomTextField(
                                  hintText: AppLabelMobile.enterOwnerName,
                                  validator:
                                      ValidationHelpers().emptyStringValidator,
                                  controller: ownerFullNameController),
                              AppSpacing.height20,
                              Text(
                                AppLabelMobile.directorIDNumber,
                                style: AppTextStyle.bodySmall,
                              ),
                              AppSpacing.height10,
                              CustomTextField(
                                  hintText: AppLabelMobile.enterDirectorIDNumbe,
                                  validator:
                                      ValidationHelpers().emptyStringValidator,
                                  controller: ownerIdNumberController),
                            ],
                          ),

                        ////////  ================ BUSSINESS DOCUMENTS

                        AppSpacing.height40,
                        TextWithStaric(
                          firstText: "Bussiness Owner Documents",
                          secondText: "*",
                          textStyle: AppTextStyle.displaySmall,
                        ),

                        AppSpacing.height10,
                        const Divider(
                          color: appTheme,
                        ),

                        AppSpacing.height20,

                        Column(
                          children: [
                            isNotOwner == true
                                ? const SizedBox()
                                : DottedBorderFileUploaderMobile(
                                    title: "Passport Document Photo",
                                    subtitle: (passportFileBusinessOwner ==
                                                null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? AppLabelMobile.fileUploadFormats
                                        : "Upload Completed",
                                    icon: AppImages.upload,
                                    isFileUploaded:
                                        (passportFileBusinessOwner != null ||
                                            bussinessOwnerEmirateIdPassportPath
                                                .isNotEmpty),
                                    buttonText: (passportFileBusinessOwner ==
                                                null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                    buttonBorderColor:
                                        (passportFileBusinessOwner == null &&
                                                bussinessOwnerEmirateIdPassportPath
                                                    .isEmpty)
                                            ? appTheme
                                            : mintGreen,
                                    buttonColor: (passportFileBusinessOwner ==
                                                null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? white
                                        : mintGreen,
                                    titleTextStyle: (passportFileBusinessOwner ==
                                                null &&
                                            bussinessOwnerEmirateIdPassportPath
                                                .isEmpty)
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                    subtitleTextStyle: AppTextStyle.bodySmall
                                        .copyWith(fontSize: 10),
                                    buttonTextStyle:
                                        AppTextStyle.bodySmall.copyWith(
                                      fontSize: 10,
                                      color: (passportFileBusinessOwner ==
                                                  null &&
                                              bussinessOwnerEmirateIdPassportPath
                                                  .isEmpty)
                                          ? appTheme
                                          : white,
                                    ),
                                    onButtonPressed: () {
                                      if (passportFileBusinessOwner != null) {
                                        showFilePreview(
                                          context: context,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                          file: passportFileBusinessOwner,
                                        );
                                      } else if (bussinessOwnerEmirateIdPassportPath
                                          .isNotEmpty) {
                                        FilePreviewServiceDia.previewFile(
                                          context: context,
                                          fileUrl:
                                              bussinessOwnerEmirateIdPassportPath,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                        );
                                      }
                                    },
                                    onChangedFileButtonPressed: () {
                                      _pickAndShowImage(
                                        fileType: FileTypeKeys
                                            .passportFileBusinessOwner,
                                        allowedExtensions: "pdf",
                                      );
                                    },
                                    onPickDateOnpressed: () {
                                      selectExpiryDate(
                                        context,
                                        passportExpiryBusinessOwner,
                                        (selectedDate) {
                                          setState(() {
                                            passportExpiryBusinessOwner =
                                                selectedDate;
                                          });
                                        },
                                      );
                                    },
                                    pickedExpiryDate:
                                        formatDate(passportExpiryBusinessOwner),
                                  ),
                            AppSpacing.height10,
                            DottedBorderFileUploaderMobile(
                              title: "Driving Licence Front",
                              subtitle: (emiratesIdFrontFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdFrontPath.isEmpty)
                                  ? AppLabelMobile.fileUploadFormats
                                  : "Upload Completed",
                              icon: AppImages.upload,
                              isFileUploaded:
                                  (emiratesIdFrontFileBusinessOwner != null ||
                                      bussinessOwnerEmirateIdFrontPath
                                          .isNotEmpty),
                              buttonText: (emiratesIdFrontFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdFrontPath.isEmpty)
                                  ? AppLabelMobile.selectFile
                                  : AppLabelMobile.view,
                              buttonBorderColor:
                                  (emiratesIdFrontFileBusinessOwner == null &&
                                          bussinessOwnerEmirateIdFrontPath
                                              .isEmpty)
                                      ? appTheme
                                      : mintGreen,
                              buttonColor: (emiratesIdFrontFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdFrontPath.isEmpty)
                                  ? white
                                  : mintGreen,
                              titleTextStyle:
                                  (emiratesIdFrontFileBusinessOwner == null &&
                                          bussinessOwnerEmirateIdFrontPath
                                              .isEmpty)
                                      ? AppTextStyle.displaySmall
                                      : AppTextStyle.titleSmall,
                              subtitleTextStyle:
                                  AppTextStyle.bodySmall.copyWith(fontSize: 10),
                              buttonTextStyle: AppTextStyle.bodySmall.copyWith(
                                fontSize: 10,
                                color:
                                    (emiratesIdFrontFileBusinessOwner == null &&
                                            bussinessOwnerEmirateIdFrontPath
                                                .isEmpty)
                                        ? appTheme
                                        : white,
                              ),
                              onButtonPressed: () {
                                if (emiratesIdFrontFileBusinessOwner != null) {
                                  showFilePreview(
                                    context: context,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                    file: emiratesIdFrontFileBusinessOwner,
                                  );
                                } else if (bussinessOwnerEmirateIdFrontPath
                                    .isNotEmpty) {
                                  FilePreviewServiceDia.previewFile(
                                    context: context,
                                    fileUrl: bussinessOwnerEmirateIdFrontPath,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                  );
                                }
                              },
                              onChangedFileButtonPressed: () {
                                _pickAndShowImage(
                                  fileType: FileTypeKeys
                                      .emiratesIdFrontFileBusinessOwner,
                                  allowedExtensions: "pdf",
                                );
                              },
                              onPickDateOnpressed: () {
                                selectExpiryDate(
                                  context,
                                  emiratesIdFrontExpiryBusinessOwner,
                                  (selectedDate) {
                                    setState(() {
                                      emiratesIdFrontExpiryBusinessOwner =
                                          selectedDate;
                                    });
                                  },
                                );
                              },
                              pickedExpiryDate: formatDate(
                                  emiratesIdFrontExpiryBusinessOwner),
                            ),
                            AppSpacing.height10,
                            DottedBorderFileUploaderMobile(
                              title: "Driving Licence Back",
                              subtitle: (emiratesIdBackFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdBackPath.isEmpty)
                                  ? AppLabelMobile.fileUploadFormats
                                  : "Upload Completed",
                              icon: AppImages.upload,
                              isFileUploaded:
                                  (emiratesIdBackFileBusinessOwner != null ||
                                      bussinessOwnerEmirateIdBackPath
                                          .isNotEmpty),
                              buttonText: (emiratesIdBackFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdBackPath.isEmpty)
                                  ? AppLabelMobile.selectFile
                                  : AppLabelMobile.view,
                              buttonBorderColor:
                                  (emiratesIdBackFileBusinessOwner == null &&
                                          bussinessOwnerEmirateIdBackPath
                                              .isEmpty)
                                      ? appTheme
                                      : mintGreen,
                              buttonColor: (emiratesIdBackFileBusinessOwner ==
                                          null &&
                                      bussinessOwnerEmirateIdBackPath.isEmpty)
                                  ? white
                                  : mintGreen,
                              titleTextStyle:
                                  (emiratesIdBackFileBusinessOwner == null &&
                                          bussinessOwnerEmirateIdBackPath
                                              .isEmpty)
                                      ? AppTextStyle.displaySmall
                                      : AppTextStyle.titleSmall,
                              subtitleTextStyle:
                                  AppTextStyle.bodySmall.copyWith(fontSize: 10),
                              buttonTextStyle: AppTextStyle.bodySmall.copyWith(
                                fontSize: 10,
                                color: (emiratesIdBackFileBusinessOwner ==
                                            null &&
                                        bussinessOwnerEmirateIdBackPath.isEmpty)
                                    ? appTheme
                                    : white,
                              ),
                              onButtonPressed: () {
                                if (emiratesIdBackFileBusinessOwner != null) {
                                  showFilePreview(
                                    context: context,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                    file: emiratesIdBackFileBusinessOwner,
                                  );
                                } else if (bussinessOwnerEmirateIdBackPath
                                    .isNotEmpty) {
                                  FilePreviewServiceDia.previewFile(
                                    context: context,
                                    fileUrl: bussinessOwnerEmirateIdBackPath,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                  );
                                }
                              },
                              onChangedFileButtonPressed: () {
                                _pickAndShowImage(
                                  fileType: FileTypeKeys
                                      .emiratesIdBackFileBusinessOwner,
                                  allowedExtensions: "pdf",
                                );
                              },
                              showDate: false,
                            ),
                            AppSpacing.height40,
                            TextWithStaric(
                              firstText: "Bussiness Documents",
                              secondText: "*",
                              textStyle: AppTextStyle.displaySmall,
                            ),
                            AppSpacing.height10,
                            const Divider(
                              color: appTheme,
                            ),
                            AppSpacing.height20,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppSpacing.height10,
                                DottedBorderFileUploaderMobile(
                                  title: AppLabelMobile.tradeLicenseDocument,
                                  subtitle:
                                      (tradeLicenseFileBusinessOwner == null &&
                                              tradeLicenseDocPath.isEmpty)
                                          ? AppLabelMobile.fileUploadFormats
                                          : "Upload Completed",
                                  icon: AppImages.upload,
                                  isFileUploaded:
                                      (tradeLicenseFileBusinessOwner != null ||
                                          tradeLicenseDocPath.isNotEmpty),
                                  buttonText:
                                      (tradeLicenseFileBusinessOwner == null &&
                                              tradeLicenseDocPath.isEmpty)
                                          ? AppLabelMobile.selectFile
                                          : AppLabelMobile.view,
                                  buttonBorderColor:
                                      (tradeLicenseFileBusinessOwner == null &&
                                              tradeLicenseDocPath.isEmpty)
                                          ? appTheme
                                          : mintGreen,
                                  buttonColor:
                                      (tradeLicenseFileBusinessOwner == null &&
                                              tradeLicenseDocPath.isEmpty)
                                          ? white
                                          : mintGreen,
                                  titleTextStyle:
                                      (tradeLicenseFileBusinessOwner == null &&
                                              tradeLicenseDocPath.isEmpty)
                                          ? AppTextStyle.displaySmall
                                          : AppTextStyle.titleSmall,
                                  subtitleTextStyle: AppTextStyle.bodySmall
                                      .copyWith(fontSize: 10),
                                  buttonTextStyle:
                                      AppTextStyle.bodySmall.copyWith(
                                    fontSize: 10,
                                    color: (tradeLicenseFileBusinessOwner ==
                                                null &&
                                            tradeLicenseDocPath.isEmpty)
                                        ? appTheme
                                        : white,
                                  ),
                                  onButtonPressed: () {
                                    if (tradeLicenseFileBusinessOwner != null) {
                                      showFilePreview(
                                        context: context,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                        file: tradeLicenseFileBusinessOwner,
                                      );
                                    } else if (tradeLicenseDocPath.isNotEmpty) {
                                      FilePreviewServiceDia.previewFile(
                                        context: context,
                                        fileUrl: tradeLicenseDocPath,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                      );
                                    }
                                  },
                                  onChangedFileButtonPressed: () {
                                    _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .tradeLicenseFileBusinessOwner,
                                      allowedExtensions: "pdf",
                                    );
                                  },
                                  onPickDateOnpressed: () {
                                    selectExpiryDate(
                                      context,
                                      tradeLicenseExpiryBusinessOwner,
                                      (selectedDate) {
                                        setState(() {
                                          tradeLicenseExpiryBusinessOwner =
                                              selectedDate;
                                        });
                                      },
                                    );
                                  },
                                  pickedExpiryDate: formatDate(
                                      tradeLicenseExpiryBusinessOwner),
                                ),
                                AppSpacing.height10,
                                AppSpacing.height10,
                                DottedBorderFileUploaderMobile(
                                  title: AppLabelMobile.taxRegistrationDocument,
                                  subtitle: (taxRegistrationFileBusinessOwner ==
                                              null &&
                                          taxRegDocPath.isEmpty)
                                      ? AppLabelMobile.fileUploadFormats
                                      : "Upload Completed",
                                  icon: AppImages.upload,
                                  isFileUploaded:
                                      (taxRegistrationFileBusinessOwner !=
                                              null ||
                                          taxRegDocPath.isNotEmpty),
                                  buttonText:
                                      (taxRegistrationFileBusinessOwner ==
                                                  null &&
                                              taxRegDocPath.isEmpty)
                                          ? AppLabelMobile.selectFile
                                          : AppLabelMobile.view,
                                  buttonBorderColor:
                                      (taxRegistrationFileBusinessOwner ==
                                                  null &&
                                              taxRegDocPath.isEmpty)
                                          ? appTheme
                                          : mintGreen,
                                  buttonColor:
                                      (taxRegistrationFileBusinessOwner ==
                                                  null &&
                                              taxRegDocPath.isEmpty)
                                          ? white
                                          : mintGreen,
                                  titleTextStyle:
                                      (taxRegistrationFileBusinessOwner ==
                                                  null &&
                                              taxRegDocPath.isEmpty)
                                          ? AppTextStyle.displaySmall
                                          : AppTextStyle.titleSmall,
                                  subtitleTextStyle: AppTextStyle.bodySmall
                                      .copyWith(fontSize: 10),
                                  buttonTextStyle:
                                      AppTextStyle.bodySmall.copyWith(
                                    fontSize: 10,
                                    color: (taxRegistrationFileBusinessOwner ==
                                                null &&
                                            taxRegDocPath.isEmpty)
                                        ? appTheme
                                        : white,
                                  ),
                                  onButtonPressed: () {
                                    if (taxRegistrationFileBusinessOwner !=
                                        null) {
                                      showFilePreview(
                                        context: context,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                        file: taxRegistrationFileBusinessOwner,
                                      );
                                    } else if (taxRegDocPath.isNotEmpty) {
                                      FilePreviewServiceDia.previewFile(
                                        context: context,
                                        fileUrl: taxRegDocPath,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                      );
                                    }
                                  },
                                  onChangedFileButtonPressed: () {
                                    _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .taxRegistrationFileBusinessOwner,
                                      allowedExtensions: "pdf",
                                    );
                                  },
                                  onPickDateOnpressed: () {
                                    selectExpiryDate(
                                      context,
                                      taxRegistrationExpiryBusinessOwner,
                                      (selectedDate) {
                                        setState(() {
                                          taxRegistrationExpiryBusinessOwner =
                                              selectedDate;
                                        });
                                      },
                                    );
                                  },
                                  pickedExpiryDate: formatDate(
                                      taxRegistrationExpiryBusinessOwner),
                                ),
                                AppSpacing.height10,
                                AppSpacing.height10,
                                DottedBorderFileUploaderMobile(
                                  title: AppLabelMobile.proofOfAddressDocument,
                                  subtitle: (proofOfAddressFileBusinessOwner ==
                                              null &&
                                          proofOfAddressPath.isEmpty)
                                      ? AppLabelMobile.fileUploadFormats
                                      : "Upload Completed",
                                  icon: AppImages.upload,
                                  isFileUploaded:
                                      (proofOfAddressFileBusinessOwner !=
                                              null ||
                                          proofOfAddressPath.isNotEmpty),
                                  buttonText:
                                      (proofOfAddressFileBusinessOwner ==
                                                  null &&
                                              proofOfAddressPath.isEmpty)
                                          ? AppLabelMobile.selectFile
                                          : AppLabelMobile.view,
                                  buttonBorderColor:
                                      (proofOfAddressFileBusinessOwner ==
                                                  null &&
                                              proofOfAddressPath.isEmpty)
                                          ? appTheme
                                          : mintGreen,
                                  buttonColor:
                                      (proofOfAddressFileBusinessOwner ==
                                                  null &&
                                              proofOfAddressPath.isEmpty)
                                          ? white
                                          : mintGreen,
                                  titleTextStyle:
                                      (proofOfAddressFileBusinessOwner ==
                                                  null &&
                                              proofOfAddressPath.isEmpty)
                                          ? AppTextStyle.displaySmall
                                          : AppTextStyle.titleSmall,
                                  subtitleTextStyle: AppTextStyle.bodySmall
                                      .copyWith(fontSize: 10),
                                  buttonTextStyle:
                                      AppTextStyle.bodySmall.copyWith(
                                    fontSize: 10,
                                    color: (proofOfAddressFileBusinessOwner ==
                                                null &&
                                            proofOfAddressPath.isEmpty)
                                        ? appTheme
                                        : white,
                                  ),
                                  onButtonPressed: () {
                                    if (proofOfAddressFileBusinessOwner !=
                                        null) {
                                      showFilePreview(
                                        context: context,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                        file: proofOfAddressFileBusinessOwner,
                                      );
                                    } else if (proofOfAddressPath.isNotEmpty) {
                                      FilePreviewServiceDia.previewFile(
                                        context: context,
                                        fileUrl: proofOfAddressPath,
                                        scaffoldMessenger:
                                            ScaffoldMessenger.of(context),
                                      );
                                    }
                                  },
                                  onChangedFileButtonPressed: () {
                                    _pickAndShowImage(
                                      fileType: FileTypeKeys
                                          .proofOfAddressFileBusinessOwner,
                                      allowedExtensions: "pdf",
                                    );
                                  },
                                  onPickDateOnpressed: () {
                                    selectExpiryDate(
                                      context,
                                      proofOfAddressExpiryBusinessOwner,
                                      (selectedDate) {
                                        setState(() {
                                          proofOfAddressExpiryBusinessOwner =
                                              selectedDate;
                                        });
                                      },
                                    );
                                  },
                                  pickedExpiryDate: formatDate(
                                      proofOfAddressExpiryBusinessOwner),
                                ),
                              ],
                            ),
                          ],
                        ),

                        AppSpacing.height20,

                        // Row(
                        //   crossAxisAlignment: CrossAxisAlignment.start,
                        //   children: [
                        //     Checkbox(
                        //       activeColor: primaryColor,
                        //       value: authorizedAgreement,
                        //       onChanged: (value) {
                        //         context
                        //             .read<UserProfileBloc>()
                        //             .add(AuthorizedPolicyCheckBoxEvent());
                        //       },
                        //     ),
                        //     Expanded(
                        //       child: Padding(
                        //         padding: const EdgeInsets.only(top: 10),
                        //         child: PasswordStrengthText(
                        //           normalText1:
                        //               AppLabelMobile.registrationConfirmation,
                        //           boldText1: AppLabelMobile.authorizationStatus,
                        //           normalText2: AppLabelMobile.actionDescription,
                        //           boldText2: AppLabelMobile.platformName,
                        //           normalText3: "",
                        //           boldText3: "",
                        //           normalTextStyle: AppTextStyle.bodySmall,
                        //           boldTextStyle: AppTextStyle.bodySmall
                        //               .copyWith(
                        //                   color: appTheme,
                        //                   fontWeight: FontWeight.w600),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        // AppSpacing.height20,

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              activeColor: primaryColor,
                              value: termAndCondition,
                              onChanged: (value) {
                                context
                                    .read<UserProfileBloc>()
                                    .add(TermAndConditionsChecBoxEvent());
                              },
                            ),
                            // Expanded(
                            //   child: Padding(
                            //     padding: const EdgeInsets.only(top: 10),
                            //     child: PasswordStrengthText(
                            //       normalText1: AppLabelMobile.agreement,
                            //       boldText1: AppLabelMobile.termsAndConditionss,
                            //       normalText2:
                            //           AppLabelMobile.accountDeactivationReasons,
                            //       boldText2: "",
                            //       normalText3: "",
                            //       boldText3: "",
                            //       normalTextStyle: AppTextStyle.bodySmall,
                            //       boldTextStyle: AppTextStyle.bodySmall
                            //           .copyWith(
                            //               color: appTheme,
                            //               fontWeight: FontWeight.w600),
                            //     ),
                            //   ),
                            // ),

                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: RichText(
                                  text: TextSpan(
                                    style: AppTextStyle.bodySmall,
                                    children: [
                                      const TextSpan(
                                          text: AppLabelMobile.agreement),
                                      TextSpan(
                                        text:
                                            AppLabelMobile.termsAndConditionss,
                                        style: AppTextStyle.bodySmall.copyWith(
                                          color: primaryColor,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration
                                              .underline, // underline the text
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () async {
                                            final Uri url = Uri.parse(
                                                TERMSANDCONDITIONSURL);
                                            try {
                                              await launchUrl(url,
                                                  mode: LaunchMode
                                                      .externalApplication);
                                            } catch (e) {
                                              showMessageDialog(
                                                context,
                                                "Could not open the website.",
                                                isWarning: true,
                                              );
                                            }
                                          },
                                      ),
                                      const TextSpan(
                                          text: AppLabelMobile
                                              .accountDeactivationReasons),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.height20,
                        Center(
                          child: CustomButton(
                              isLoading: isButtonLoading,
                              width: double.infinity,
                              text: AppLabelMobile.saveChanges,
                              borderRadius: 12,
                              backgroundColor: termAndCondition == false
                                  ? appTheme
                                  : primaryColor,
                              textStyle: AppTextStyle.labelMedium,
                              onPressed: () async {
                                VendorSessionController().vandorId =
                                    vendorProfile?.vendId ?? "";
                                if (termAndCondition == true) {
                                  ProfileService(
                                          callType: "update",
                                          context: context,
                                          firstNameController:
                                              firstNameController,
                                          lastNameController:
                                              lastNameController,
                                          accountOwnerEmailController:
                                              accountOwnerEmailController,
                                          accountOwnerPhoneController:
                                              accountOwnerPhoneController,
                                          officeBuildingController:
                                              officeBuildingController,
                                          bussinessEmailAddressController:
                                              bussinessEmailAddressController,
                                          ownerIdNumberController:
                                              ownerIdNumberController,
                                          ownerFullNameController:
                                              ownerFullNameController,
                                          statePositionRelationController:
                                              statePositionRelationController,
                                          location: location,
                                          community: community,
                                          termAndCondition: termAndCondition,
                                          proofOfAddressExpiryBusinessOwner:
                                              proofOfAddressExpiryBusinessOwner
                                                  .toString(),
                                          taxRegistrationExpiryBusinessOwner:
                                              taxRegistrationExpiryBusinessOwner
                                                  .toString(),
                                          tradeLicenseExpiryBusinessOwner:
                                              tradeLicenseExpiryBusinessOwner
                                                  .toString(),
                                          emiratesIdFrontExpiryAccountOwner:
                                              emiratesIdFrontExpiryAccountOwner
                                                  .toString(),
                                          emiratesIdFrontExpiryBusinessOwner:
                                              emiratesIdFrontExpiryBusinessOwner
                                                  .toString(),
                                          passportExpiryBusinessOwner:
                                              passportExpiryBusinessOwner
                                                  .toString(),
                                          isOwner: isNotOwner == false
                                              ? true
                                              : false,
                                          authorizedAgreement:
                                              authorizedAgreement,
                                          bussinessCountryCode:
                                              bussinessCountryCode.toString(),
                                          bussinessPhone: bussinessPhoneController.text,
                                          filePicker: _filePicker,
                                          address:
                                              officeBuildingController.text,
                                          businessName:
                                              bussineesNameController.text,
                                          formKey: formKey,
                                          isNotOwner:
                                              isNotOwner == true ? true : false)
                                      .submitProfileData();
                                }
                              }),
                        ),
                        AppSpacing.height20,
                        Center(
                          child: CustomButton(
                              width: double.infinity,
                              text: AppLabelMobile.cancel,
                              borderRadius: 12,
                              backgroundColor: transparent,
                              textStyle: AppTextStyle.labelMedium
                                  .copyWith(color: primaryColor),
                              onPressed: () {}),
                        ),
                        AppSpacing.height20,

                        PasswordStrengthText(
                          normalText1: "",
                          boldText1: AppLabelMobile.noteTitle,
                          normalText2: AppLabelMobile.documentVerificationInfo,
                          boldText2: " support@pick-a-part.ca ",
                          normalText3: AppLabelMobile.orSeparator,
                          boldText3: "+1 (647) 468-1071",
                          normalTextStyle: AppTextStyle.bodySmall.copyWith(
                            color: dangerColor,
                          ),
                          boldTextStyle: AppTextStyle.bodySmall.copyWith(
                              color: dangerColor, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }
}
