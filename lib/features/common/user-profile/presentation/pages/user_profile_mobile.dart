// ignore_for_file: must_be_immutable, use_build_context_synchronously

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
import 'package:picksapart/core/helper/user_profile_validator.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_viewer/file_viewer_mobile.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/widgets/common/country_picker.dart';
import 'package:picksapart/core/widgets/common/custom_button.dart';
import 'package:picksapart/core/widgets/common/custom_text_field.dart';
import 'package:picksapart/core/widgets/common/dotted_file_uploader_mobile.dart';
import 'package:picksapart/core/widgets/common/passward_strength_ins.dart';
import 'package:picksapart/core/widgets/common/reuseable_dropdown.dart';
import 'package:picksapart/core/widgets/common/staric_with_text_widget.dart';
import 'package:picksapart/core/widgets/google_map_screen.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/features/common/user-profile/presentation/widgets/google_map_location_search.dart';
import 'package:url_launcher/url_launcher.dart';

class UserProfileMobile extends StatefulWidget {
  const UserProfileMobile({
    super.key,
  });

  @override
  State<UserProfileMobile> createState() => _UserProfileMobileState();
}

class _UserProfileMobileState extends State<UserProfileMobile> {
  String profileImage = "";
  bool isGarage =
      SessionController().selectedBussinessType == BussinessTypes.serviceShop
          ? true
          : false;
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  String accountOwnerPhone = "";
  String bussinessPhone = "";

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

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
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

  // ============ For Garege
  DateTime? registrationCertificateExpiry;
  DateTime? proofOfLocationExpiry;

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

  ///   for garege
  PlatformFile? registrationCertificate;
  PlatformFile? proofOfLocation;

  Future<void> _pickAndShowImage({
    String? fileType,
    String? allowedExtensions,
  }) async {
    await _filePicker.pickFileMobile(fileType?.trim() ?? "", context,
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
        case FileTypeKeys.registrationCertificate:
          registrationCertificate = _filePicker.registrationCertificate;
          break;
        case FileTypeKeys.proofOfLocation:
          proofOfLocation = _filePicker.proofOfLocation;
          break;
        default:
          break;
      }
    });
  }

  /// ============= LOGOUT USER AFTER SUCCESSFULL RES
  void logoutUser() async {
    final mainBoxMixin = serviceLocator<MainBoxMixin>();
    context.goNamed(
      Routes.login.name,
      extra: {'clearStack': true},
    );
    await mainBoxMixin.logoutBox();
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

    debugPrint("Selected Bussiness Type Is Garage $isGarage");

    accountOwnerflage = '🇦🇪';
    bussinessflage = '🇦🇪';
    accountOwnerCountryCode = '+1';
    bussinessCountryCode = '+1';

    firstNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "";
    lastNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "";
    accountOwnerEmailController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    accountOwnerPhoneController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    profileImage =
        MainBoxMixin.mainBox?.get(MainBoxKeys.normalUserProfileImage.name) ??
            "";
  }

  Future<void> saveVendor(String vendorId) async {
    await MainBoxMixin().addData(MainBoxKeys.vendorId, vendorId);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    accountOwnerEmailController.dispose();
    statePositionRelationController.dispose();
    bussineesNameController.dispose();
    officeBuildingController.dispose();
    bussinessEmailAddressController.dispose();
    ownerFullNameController.dispose();
    ownerIdNumberController.dispose();
    accountOwnerPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    return BlocConsumer<UserProfileBloc, UserProfileState>(
      listener: (context, state) {
        if (state is SaveVendorProfileDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveVendorProfileDataSuccess) {
          saveVendor(state.profileTextDataResponse.data?.vendId ?? "");
        } else if (state is SaveVendorProfileImageDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveVendorProfileImageDataSuccess) {
          // showMessageDialog(
          //     context, state.profileFileDataResponse.message ?? "");

          context.pushNamed(Routes.checkProfileVerificationSection.name);
        }
        if (state is SaveGarageProfileTextDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveGarageImageDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveGarageImageDataSuccess) {
          showMessageDialog(
              context, state.garageProfileUploadFileDataEntity.message);

          //====================  LOGOUT USER AFTER GETTING SUCCESSFULL RESPONSE

          logoutUser();
        }
      },
      builder: (context, state) {
        bool isButtonLoading = state is SaveVendorProfileDataLoading ||
            state is SaveVendorProfileImageDataLoading ||
            state is SaveGarageProfileTextDataLoading ||
            state is SaveGarageImageDataLoading;

        String location = 'Select Province';
        String community = 'Select City';
        bool isOwner = true;
        bool isNotOwner = false;
        bool authorizedAgreement = false;
        bool termAndCondition = false;
        List<String> availableCommunitise = [];
        //    List<String> availableCommunitise = [];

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
            hasAppBar: true,
            onBackPress: () {
              context.pop(true);
            },
            child: Padding(
              padding: AppSpacing.paddingH10V40,
              child: Container(
                width: double.infinity,
                decoration: customContainerDecoration(borderRadius: 12),
                child: Padding(
                  padding: AppSpacing.paddingH20V20,
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                  SessionController().bussinessName,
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
                          hintText: "+1 000 000 000",
                          validator: ValidationHelpers().emptyStringValidator,
                        ),

                        isGarage
                            ? const SizedBox()
                            : Row(
                                children: [
                                  Checkbox(
                                    activeColor: primaryColor,
                                    value: isOwner,
                                    onChanged: (value) {
                                      context.read<UserProfileBloc>().add(
                                          OwnerCheckboxToggled(value ?? false));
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
                        isGarage
                            ? const SizedBox()
                            : Row(
                                children: [
                                  Checkbox(
                                    activeColor: primaryColor,
                                    value: isNotOwner,
                                    onChanged: (value) {
                                      context.read<UserProfileBloc>().add(
                                          NotOwnerCheckboxToggled(
                                              value ?? false));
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
                                title: AppLabelMobile.ownerPassportPhoto,
                                subtitle: AppLabelMobile.fileUploadFormats,
                                onButtonPressed: () {
                                  if (passportFileBusinessOwner == null) {
                                    _pickAndShowImage(
                                      // context: context,
                                      fileType: FileTypeKeys
                                          .passportFileBusinessOwner,
                                    );
                                  } else {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: passportFileBusinessOwner,
                                    );
                                  }
                                },
                                icon: AppImages.upload,
                                //     isSmallDevice: true,
                                buttonText: passportFileBusinessOwner == null
                                    ? AppLabelMobile.selectFile
                                    : AppLabelMobile.view,
                                buttonBorderColor:
                                    passportFileBusinessOwner == null
                                        ? appTheme
                                        : mintGreen,
                                buttonColor: passportFileBusinessOwner == null
                                    ? white
                                    : mintGreen,
                                titleTextStyle:
                                    passportFileBusinessOwner == null
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                subtitleTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                ),
                                buttonTextStyle: AppTextStyle.bodySmall
                                    .copyWith(
                                        fontSize: 10,
                                        color: passportFileBusinessOwner == null
                                            ? appTheme
                                            : white),

                                isFileUploaded:
                                    passportFileBusinessOwner == null
                                        ? false
                                        : true,

                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                    // context: context,
                                    fileType:
                                        FileTypeKeys.passportFileBusinessOwner,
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
                                title: "Driving License Front",
                                subtitle: AppLabelMobile.fileUploadFormats,
                                onButtonPressed: () {
                                  if (emiratesIdFrontFileAccountOwner == null) {
                                    _pickAndShowImage(
                                        // context: context,
                                        fileType: FileTypeKeys
                                            .emiratesIdFrontFileAccountOwner);
                                  } else {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: emiratesIdFrontFileAccountOwner,
                                    );
                                  }
                                },
                                buttonText:
                                    emiratesIdFrontFileAccountOwner == null
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                icon: AppImages.upload,
                                buttonBorderColor:
                                    emiratesIdFrontFileAccountOwner == null
                                        ? appTheme
                                        : mintGreen,
                                buttonColor:
                                    emiratesIdFrontFileAccountOwner == null
                                        ? white
                                        : mintGreen,
                                titleTextStyle:
                                    emiratesIdFrontFileAccountOwner == null
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                subtitleTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                ),
                                buttonTextStyle: AppTextStyle.bodySmall
                                    .copyWith(
                                        fontSize: 10,
                                        color:
                                            emiratesIdFrontFileAccountOwner ==
                                                    null
                                                ? appTheme
                                                : white),
                                isFileUploaded:
                                    emiratesIdFrontFileAccountOwner == null
                                        ? false
                                        : true,
                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                      // context: context,
                                      fileType: FileTypeKeys
                                          .emiratesIdFrontFileAccountOwner);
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
                                title: "Driving License Back",
                                subtitle: AppLabelMobile.fileUploadFormats,
                                onButtonPressed: () {
                                  if (emiratesIdBackFileAccountOwner == null) {
                                    _pickAndShowImage(
                                        // context: context,
                                        fileType: FileTypeKeys
                                            .emiratesIdBackFileAccountOwner);
                                  } else {
                                    showFilePreview(
                                      context: context,
                                      scaffoldMessenger:
                                          ScaffoldMessenger.of(context),
                                      file: emiratesIdBackFileAccountOwner,
                                    );
                                  }
                                },
                                //     isSmallDevice: true,
                                buttonText:
                                    emiratesIdBackFileAccountOwner == null
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                icon: AppImages.upload,
                                buttonBorderColor:
                                    emiratesIdBackFileAccountOwner == null
                                        ? appTheme
                                        : mintGreen,
                                buttonColor:
                                    emiratesIdBackFileAccountOwner == null
                                        ? white
                                        : mintGreen,
                                titleTextStyle:
                                    emiratesIdBackFileAccountOwner == null
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                subtitleTextStyle:
                                    AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                ),
                                buttonTextStyle: AppTextStyle.bodySmall
                                    .copyWith(
                                        fontSize: 10,
                                        color: emiratesIdBackFileAccountOwner ==
                                                null
                                            ? appTheme
                                            : white),

                                isFileUploaded:
                                    emiratesIdBackFileAccountOwner == null
                                        ? false
                                        : true,

                                onChangedFileButtonPressed: () {
                                  _pickAndShowImage(
                                      // context: context,
                                      fileType: FileTypeKeys
                                          .emiratesIdFrontFileAccountOwner);
                                },

                                showDate: false,
                              ),
                            ],
                          ),

                        // =======================   Bussiness Details
                        AppSpacing.height40,
                        TextWithStaric(
                          firstText: "Bussiness Details",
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
                            bussinessLogo == null
                                ? GestureDetector(
                                    onTap: () {
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType: FileTypeKeys.bussinessLogo);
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
                                          fileType: FileTypeKeys.bussinessLogo);
                                    },
                                    child: Container(
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border:
                                              Border.all(color: primaryColor)),
                                      child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.file(
                                            File(bussinessLogo!.path ?? ""),
                                            // File(bussinessLogo.path ?? ""),
                                            fit: BoxFit.cover,
                                          )),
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
                        Container(
                          decoration: boxDecorationWithColorAndRadius(
                              color: backgroundLight,
                              radius: BorderRadius.circular(6)),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: CustomCountryCodePicker(
                                  onChanged: (val) {
                                    setState(() {
                                      bussinessCountryCode = val.dialCode;
                                    });
                                  },
                                ),
                              ),
                              Expanded(
                                flex: 5,
                                child: CustomTextField(
                                  hintText: "(00) (000) (0000)",
                                  prefixText: "$bussinessCountryCode",
                                  keyboardType: TextInputType.phone,
                                  validator:
                                      ValidationHelpers().emptyStringValidator,
                                  onChanged: (v) {
                                    bussinessPhone = v;
                                  },
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(10),
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                ),
                              ),
                            ],
                          ),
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

                        isGarage
                            ? Column(
                                children: [
                                  DottedBorderFileUploaderMobile(
                                    title: "Registration Certificate",
                                    subtitle: AppLabelMobile.fileUploadFormats,
                                    onButtonPressed: () {
                                      if (registrationCertificate == null) {
                                        _pickAndShowImage(
                                            // context: context,
                                            fileType: FileTypeKeys
                                                .registrationCertificate,
                                            allowedExtensions:
                                                FileExtensions.pdf);
                                      } else {
                                        showFilePreview(
                                          context: context,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                          file: registrationCertificate,
                                        );
                                      }
                                    },
                                    icon: AppImages.upload,
                                    //     isSmallDevice: true,
                                    buttonText: registrationCertificate == null
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                    buttonBorderColor:
                                        registrationCertificate == null
                                            ? appTheme
                                            : mintGreen,
                                    buttonColor: registrationCertificate == null
                                        ? white
                                        : mintGreen,
                                    titleTextStyle:
                                        registrationCertificate == null
                                            ? AppTextStyle.displaySmall
                                            : AppTextStyle.titleSmall,
                                    subtitleTextStyle:
                                        AppTextStyle.bodySmall.copyWith(
                                      fontSize: 10,
                                    ),
                                    buttonTextStyle: AppTextStyle.bodySmall
                                        .copyWith(
                                            fontSize: 10,
                                            color:
                                                registrationCertificate == null
                                                    ? appTheme
                                                    : white),

                                    isFileUploaded:
                                        registrationCertificate == null
                                            ? false
                                            : true,

                                    onChangedFileButtonPressed: () {
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType: FileTypeKeys
                                              .registrationCertificate,
                                          allowedExtensions:
                                              FileExtensions.pdf);
                                    },

                                    onPickDateOnpressed: () {
                                      selectExpiryDate(
                                        context,
                                        registrationCertificateExpiry,
                                        (selectedDate) {
                                          setState(() {
                                            registrationCertificateExpiry =
                                                selectedDate;
                                          });
                                        },
                                      );
                                    },
                                    pickedExpiryDate: formatDate(
                                        registrationCertificateExpiry),
                                  ),
                                  AppSpacing.height10,
                                  DottedBorderFileUploaderMobile(
                                    title: "Proof Of Location",
                                    subtitle: AppLabelMobile.fileUploadFormats,
                                    onButtonPressed: () {
                                      if (proofOfLocation == null) {
                                        _pickAndShowImage(
                                            // context: context,
                                            fileType:
                                                FileTypeKeys.proofOfLocation,
                                            allowedExtensions:
                                                FileExtensions.pdf);
                                      } else {
                                        showFilePreview(
                                          context: context,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                          file: proofOfLocation,
                                        );
                                      }
                                    },
                                    icon: AppImages.upload,
                                    //     isSmallDevice: true,
                                    buttonText: proofOfLocation == null
                                        ? AppLabelMobile.selectFile
                                        : AppLabelMobile.view,
                                    buttonBorderColor: proofOfLocation == null
                                        ? appTheme
                                        : mintGreen,
                                    buttonColor: proofOfLocation == null
                                        ? white
                                        : mintGreen,
                                    titleTextStyle: proofOfLocation == null
                                        ? AppTextStyle.displaySmall
                                        : AppTextStyle.titleSmall,
                                    subtitleTextStyle:
                                        AppTextStyle.bodySmall.copyWith(
                                      fontSize: 10,
                                    ),
                                    buttonTextStyle: AppTextStyle.bodySmall
                                        .copyWith(
                                            fontSize: 10,
                                            color: proofOfLocation == null
                                                ? appTheme
                                                : white),

                                    isFileUploaded:
                                        proofOfLocation == null ? false : true,

                                    onChangedFileButtonPressed: () {
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType:
                                              FileTypeKeys.proofOfLocation,
                                          allowedExtensions:
                                              FileExtensions.pdf);
                                    },

                                    onPickDateOnpressed: () {
                                      selectExpiryDate(
                                        context,
                                        proofOfLocationExpiry,
                                        (selectedDate) {
                                          setState(() {
                                            proofOfLocationExpiry =
                                                selectedDate;
                                          });
                                        },
                                      );
                                    },
                                    pickedExpiryDate:
                                        formatDate(proofOfLocationExpiry),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  isNotOwner == true
                                      ? const SizedBox()
                                      : DottedBorderFileUploaderMobile(
                                          title:
                                              AppLabelMobile.ownerPassportPhoto,
                                          subtitle:
                                              AppLabelMobile.fileUploadFormats,
                                          onButtonPressed: () {
                                            if (passportFileBusinessOwner ==
                                                null) {
                                              _pickAndShowImage(
                                                // context: context,
                                                fileType: FileTypeKeys
                                                    .passportFileBusinessOwner,
                                              );
                                            } else {
                                              showFilePreview(
                                                context: context,
                                                scaffoldMessenger:
                                                    ScaffoldMessenger.of(
                                                        context),
                                                file: passportFileBusinessOwner,
                                              );
                                            }
                                          },
                                          icon: AppImages.upload,
                                          //     isSmallDevice: true,
                                          buttonText:
                                              passportFileBusinessOwner == null
                                                  ? AppLabelMobile.selectFile
                                                  : AppLabelMobile.view,
                                          buttonBorderColor:
                                              passportFileBusinessOwner == null
                                                  ? appTheme
                                                  : mintGreen,
                                          buttonColor:
                                              passportFileBusinessOwner == null
                                                  ? white
                                                  : mintGreen,
                                          titleTextStyle:
                                              passportFileBusinessOwner == null
                                                  ? AppTextStyle.displaySmall
                                                  : AppTextStyle.titleSmall,
                                          subtitleTextStyle:
                                              AppTextStyle.bodySmall.copyWith(
                                            fontSize: 10,
                                          ),
                                          buttonTextStyle:
                                              AppTextStyle.bodySmall.copyWith(
                                                  fontSize: 10,
                                                  color:
                                                      passportFileBusinessOwner ==
                                                              null
                                                          ? appTheme
                                                          : white),

                                          isFileUploaded:
                                              passportFileBusinessOwner == null
                                                  ? false
                                                  : true,

                                          onChangedFileButtonPressed: () {
                                            _pickAndShowImage(
                                              // context: context,
                                              fileType: FileTypeKeys
                                                  .passportFileBusinessOwner,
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
                                          pickedExpiryDate: formatDate(
                                              passportExpiryBusinessOwner),
                                        ),
                                  AppSpacing.height10,
                                  DottedBorderFileUploaderMobile(
                                    title: "Driving License Front",
                                    subtitle: AppLabelMobile.fileUploadFormats,
                                    onButtonPressed: () {
                                      if (emiratesIdFrontFileBusinessOwner ==
                                          null) {
                                        _pickAndShowImage(
                                            // context: context,
                                            fileType: FileTypeKeys
                                                .emiratesIdFrontFileBusinessOwner);
                                      } else {
                                        showFilePreview(
                                          context: context,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                          file:
                                              emiratesIdFrontFileBusinessOwner,
                                        );
                                      }
                                    },
                                    icon: AppImages.upload,
                                    //     isSmallDevice: true,
                                    buttonText:
                                        emiratesIdFrontFileBusinessOwner == null
                                            ? AppLabelMobile.selectFile
                                            : AppLabelMobile.view,
                                    buttonBorderColor:
                                        emiratesIdFrontFileBusinessOwner == null
                                            ? appTheme
                                            : mintGreen,
                                    buttonColor:
                                        emiratesIdFrontFileBusinessOwner == null
                                            ? white
                                            : mintGreen,
                                    titleTextStyle:
                                        emiratesIdFrontFileBusinessOwner == null
                                            ? AppTextStyle.displaySmall
                                            : AppTextStyle.titleSmall,
                                    subtitleTextStyle:
                                        AppTextStyle.bodySmall.copyWith(
                                      fontSize: 10,
                                    ),
                                    buttonTextStyle: AppTextStyle.bodySmall
                                        .copyWith(
                                            fontSize: 10,
                                            color:
                                                emiratesIdFrontFileBusinessOwner ==
                                                        null
                                                    ? appTheme
                                                    : white),

                                    isFileUploaded:
                                        emiratesIdFrontFileBusinessOwner == null
                                            ? false
                                            : true,

                                    onChangedFileButtonPressed: () {
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType: FileTypeKeys
                                              .emiratesIdFrontFileBusinessOwner);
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
                                    title: "Driving License Back",
                                    subtitle: AppLabelMobile.fileUploadFormats,
                                    onButtonPressed: () {
                                      if (emiratesIdBackFileBusinessOwner ==
                                          null) {
                                        _pickAndShowImage(
                                            // context: context,
                                            fileType: FileTypeKeys
                                                .emiratesIdBackFileBusinessOwner);
                                      } else {
                                        showFilePreview(
                                          context: context,
                                          scaffoldMessenger:
                                              ScaffoldMessenger.of(context),
                                          file: emiratesIdBackFileBusinessOwner,
                                        );
                                      }
                                    },
                                    icon: AppImages.upload,
                                    //     isSmallDevice: true,
                                    buttonText:
                                        emiratesIdBackFileBusinessOwner == null
                                            ? AppLabelMobile.selectFile
                                            : AppLabelMobile.view,
                                    buttonBorderColor:
                                        emiratesIdBackFileBusinessOwner == null
                                            ? appTheme
                                            : mintGreen,
                                    buttonColor:
                                        emiratesIdBackFileBusinessOwner == null
                                            ? white
                                            : mintGreen,
                                    titleTextStyle:
                                        emiratesIdBackFileBusinessOwner == null
                                            ? AppTextStyle.displaySmall
                                            : AppTextStyle.titleSmall,
                                    subtitleTextStyle:
                                        AppTextStyle.bodySmall.copyWith(
                                      fontSize: 10,
                                    ),
                                    buttonTextStyle: AppTextStyle.bodySmall
                                        .copyWith(
                                            fontSize: 10,
                                            color:
                                                emiratesIdBackFileBusinessOwner ==
                                                        null
                                                    ? appTheme
                                                    : white),

                                    isFileUploaded:
                                        emiratesIdBackFileBusinessOwner == null
                                            ? false
                                            : true,

                                    onChangedFileButtonPressed: () {
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType: FileTypeKeys
                                              .emiratesIdBackFileBusinessOwner);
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      AppSpacing.height10,
                                      DottedBorderFileUploaderMobile(
                                        title:
                                            AppLabelMobile.tradeLicenseDocument,
                                        subtitle:
                                            AppLabelMobile.fileUploadFormats,
                                        onButtonPressed: () {
                                          if (tradeLicenseFileBusinessOwner ==
                                              null) {
                                            _pickAndShowImage(
                                                // context: context,
                                                fileType: FileTypeKeys
                                                    .tradeLicenseFileBusinessOwner);
                                          } else {
                                            showFilePreview(
                                              context: context,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                              file:
                                                  tradeLicenseFileBusinessOwner,
                                            );
                                          }
                                        },
                                        icon: AppImages.upload,
                                        //     isSmallDevice: true,
                                        buttonText:
                                            tradeLicenseFileBusinessOwner ==
                                                    null
                                                ? AppLabelMobile.selectFile
                                                : AppLabelMobile.view,
                                        buttonBorderColor:
                                            tradeLicenseFileBusinessOwner ==
                                                    null
                                                ? appTheme
                                                : mintGreen,
                                        buttonColor:
                                            tradeLicenseFileBusinessOwner ==
                                                    null
                                                ? white
                                                : mintGreen,
                                        titleTextStyle:
                                            tradeLicenseFileBusinessOwner ==
                                                    null
                                                ? AppTextStyle.displaySmall
                                                : AppTextStyle.titleSmall,
                                        subtitleTextStyle:
                                            AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        ),
                                        buttonTextStyle: AppTextStyle.bodySmall
                                            .copyWith(
                                                fontSize: 10,
                                                color:
                                                    tradeLicenseFileBusinessOwner ==
                                                            null
                                                        ? appTheme
                                                        : white),

                                        isFileUploaded:
                                            tradeLicenseFileBusinessOwner ==
                                                    null
                                                ? false
                                                : true,

                                        onChangedFileButtonPressed: () {
                                          _pickAndShowImage(
                                              // context: context,
                                              fileType: FileTypeKeys
                                                  .tradeLicenseFileBusinessOwner);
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
                                      DottedBorderFileUploaderMobile(
                                        title: AppLabelMobile
                                            .taxRegistrationDocument,
                                        subtitle:
                                            AppLabelMobile.fileUploadFormats,
                                        onButtonPressed: () {
                                          if (taxRegistrationFileBusinessOwner ==
                                              null) {
                                            _pickAndShowImage(
                                                // context: context,
                                                fileType: FileTypeKeys
                                                    .taxRegistrationFileBusinessOwner);
                                          } else {
                                            showFilePreview(
                                              context: context,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                              file:
                                                  taxRegistrationFileBusinessOwner,
                                            );
                                          }
                                        },
                                        icon: AppImages.upload,
                                        //     isSmallDevice: true,
                                        buttonText:
                                            taxRegistrationFileBusinessOwner ==
                                                    null
                                                ? AppLabelMobile.selectFile
                                                : AppLabelMobile.view,
                                        buttonBorderColor:
                                            taxRegistrationFileBusinessOwner ==
                                                    null
                                                ? appTheme
                                                : mintGreen,
                                        buttonColor:
                                            taxRegistrationFileBusinessOwner ==
                                                    null
                                                ? white
                                                : mintGreen,
                                        titleTextStyle:
                                            taxRegistrationFileBusinessOwner ==
                                                    null
                                                ? AppTextStyle.displaySmall
                                                : AppTextStyle.titleSmall,
                                        subtitleTextStyle:
                                            AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        ),
                                        buttonTextStyle: AppTextStyle.bodySmall
                                            .copyWith(
                                                fontSize: 10,
                                                color:
                                                    taxRegistrationFileBusinessOwner ==
                                                            null
                                                        ? appTheme
                                                        : white),

                                        isFileUploaded:
                                            taxRegistrationFileBusinessOwner ==
                                                    null
                                                ? false
                                                : true,

                                        onChangedFileButtonPressed: () {
                                          _pickAndShowImage(
                                              // context: context,
                                              fileType: FileTypeKeys
                                                  .taxRegistrationFileBusinessOwner);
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
                                      DottedBorderFileUploaderMobile(
                                        title: AppLabelMobile
                                            .proofOfAddressDocument,
                                        subtitle:
                                            AppLabelMobile.fileUploadFormats,
                                        onButtonPressed: () {
                                          if (proofOfAddressFileBusinessOwner ==
                                              null) {
                                            _pickAndShowImage(
                                                // context: context,
                                                fileType: FileTypeKeys
                                                    .proofOfAddressFileBusinessOwner);
                                          } else {
                                            showFilePreview(
                                              context: context,
                                              scaffoldMessenger:
                                                  ScaffoldMessenger.of(context),
                                              file:
                                                  proofOfAddressFileBusinessOwner,
                                            );
                                          }
                                        },
                                        icon: AppImages.upload,
                                        //     isSmallDevice: true,
                                        buttonText:
                                            proofOfAddressFileBusinessOwner ==
                                                    null
                                                ? AppLabelMobile.selectFile
                                                : AppLabelMobile.view,
                                        buttonBorderColor:
                                            proofOfAddressFileBusinessOwner ==
                                                    null
                                                ? appTheme
                                                : mintGreen,
                                        buttonColor:
                                            proofOfAddressFileBusinessOwner ==
                                                    null
                                                ? white
                                                : mintGreen,
                                        titleTextStyle:
                                            proofOfAddressFileBusinessOwner ==
                                                    null
                                                ? AppTextStyle.displaySmall
                                                : AppTextStyle.titleSmall,
                                        subtitleTextStyle:
                                            AppTextStyle.bodySmall.copyWith(
                                          fontSize: 10,
                                        ),
                                        buttonTextStyle: AppTextStyle.bodySmall
                                            .copyWith(
                                                fontSize: 10,
                                                color:
                                                    proofOfAddressFileBusinessOwner ==
                                                            null
                                                        ? appTheme
                                                        : white),

                                        isFileUploaded:
                                            proofOfAddressFileBusinessOwner ==
                                                    null
                                                ? false
                                                : true,

                                        onChangedFileButtonPressed: () {
                                          _pickAndShowImage(
                                              // context: context,
                                              fileType: FileTypeKeys
                                                  .proofOfAddressFileBusinessOwner);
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
                              textStyle: AppTextStyle.labelMedium,
                              backgroundColor: termAndCondition == false
                                  ? appTheme
                                  : primaryColor,
                              onPressed: () async {
                                if (termAndCondition == true) {
                                  SessionController().selectedBussinessType ==
                                          BussinessTypes.serviceShop
                                      ? ProfileServiceGarage(
                                          callType: "Add",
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
                                          location: location,
                                          community: community,
                                          termAndCondition: termAndCondition,
                                          proofOfLocationExpiry:
                                              proofOfLocationExpiry.toString(),
                                          registrationCertificateExpiry:
                                              registrationCertificateExpiry
                                                  .toString(),
                                          authorizedAgreement:
                                              authorizedAgreement,
                                          bussinessCountryCode:
                                              bussinessCountryCode.toString(),
                                          bussinessPhone: bussinessPhone,
                                          filePicker: _filePicker,
                                          bussinessName:
                                              SessionController().bussinessName,
                                          formKey: formKey,
                                        ).submitProfileData()
                                      : ProfileService(
                                              callType: "Add",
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
                                              termAndCondition:
                                                  termAndCondition,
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
                                                  bussinessCountryCode
                                                      .toString(),
                                              bussinessPhone: bussinessPhone,
                                              filePicker: _filePicker,
                                              formKey: formKey,
                                              address:
                                                  officeBuildingController.text,
                                              businessName: SessionController()
                                                  .bussinessName,
                                              isNotOwner: isNotOwner)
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
