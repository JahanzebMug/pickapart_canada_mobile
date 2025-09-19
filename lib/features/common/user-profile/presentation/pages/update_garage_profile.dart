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
import 'package:picksapart/core/helper/file_preview/file_preview_dia.dart';
import 'package:picksapart/core/helper/user_profile_validator.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_labels_mobile.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/constant/util.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_viewer/file_viewer_mobile.dart';
import 'package:picksapart/core/helper/validators.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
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
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/features/common/user-profile/presentation/widgets/google_map_location_search.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateGarageProfile extends StatefulWidget {
  const UpdateGarageProfile({
    super.key,
  });

  @override
  State<UpdateGarageProfile> createState() => _UpdateGarageProfileState();
}

class _UpdateGarageProfileState extends State<UpdateGarageProfile> {
  String accountOwnerName = "";
  final FilePickerPlatform _filePicker = FilePickerPlatform();
  String accountOwnerPhone = "";
  String bussinessPhone = "";
  bool termAndCondition = false;
  GarageEntity? firstGarageProfile;
  AccountEntity? accountProfile;

  String? profilePath;
  String? proofOfLocationPath;
  String? registrationCertificatePath;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController accountOwnerEmailController =
      TextEditingController();

  final TextEditingController bussineesNameController = TextEditingController();
  final TextEditingController officeBuildingController =
      TextEditingController();
  final TextEditingController bussinessEmailAddressController =
      TextEditingController();
  final TextEditingController ownerFullNameController = TextEditingController();

  final TextEditingController accountOwnerPhoneController =
      TextEditingController();
  final TextEditingController bussinessPhoneController =
      TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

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

  ///   for garege
  PlatformFile? userProfilePicture;
  PlatformFile? bussinessLogo;
  PlatformFile? registrationCertificate;
  PlatformFile? proofOfLocation;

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

  void fetchFilePaths() {
    if (firstGarageProfile?.files != null) {
      for (var file in firstGarageProfile!.files) {
        if (file.fileName.startsWith(FileNameConvention.bProfile)) {
          profilePath = file.filePath;
          debugPrint(" Profile File Name IS ${file.fileName}");

          debugPrint("Profile  Name IS ${file.filePath}");
        } else if (file.fileName
            .startsWith(FileNameConvention.proofOfLocation)) {
          proofOfLocationPath = file.filePath;
          proofOfLocationExpiry = file.expiryDate;
          debugPrint(" Proof File Name IS ${file.fileName}");

          debugPrint("Proof Path Name IS ${file.filePath}");
        } else if (file.fileName
            .startsWith(FileNameConvention.registrationCertificate)) {
          registrationCertificatePath = file.filePath;
          registrationCertificateExpiry = file.expiryDate;
          debugPrint(
              " Registration_Certificate_ File Name IS ${file.fileName}");

          debugPrint(
              " Registration_Certificate_ Path Name IS ${file.filePath}");
        }
      }
    }
  }

// =========================================
  @override
  void initState() {
    super.initState();

    accountOwnerflage = '🇨🇦';
    bussinessflage = '🇨🇦';
    accountOwnerCountryCode = '+1';
    bussinessCountryCode = '+1';
    accountOwnerName =
        "${MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? ""} ${MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? ""}";
    firstNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.firsName.name) ?? "";
    lastNameController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.lastName.name) ?? "";
    accountOwnerEmailController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";

    accountOwnerPhoneController.text =
        MainBoxMixin.mainBox?.get(MainBoxKeys.userPhone.name) ?? "";

    // =====================   INITIALIZING ENTITIESE
    firstGarageProfile = SessionController().firstGarageProfile;
    accountProfile = SessionController().accountProfile;
    fetchFilePaths();

    /// FOR BUSSINESS DETAILS

    officeBuildingController.text = firstGarageProfile?.garageLocation ?? "";
    bussinessEmailAddressController.text =
        firstGarageProfile?.garageEmail ?? "";

    termAndCondition = firstGarageProfile?.iAgreeToTerms ?? false;
    bussineesNameController.text = firstGarageProfile?.garageName ?? "";

// =========== REMOVING UAE COUNTRY CODE FROM PHONE
    String? businessPhone = firstGarageProfile?.businessPhone;

    if (businessPhone != null && businessPhone.startsWith('+1')) {
      businessPhone = businessPhone.substring(2); // remove +1
    }

    bussinessPhoneController.text = businessPhone ?? "";
  }

  @override
  Widget build(BuildContext context) {
    String? email = MainBoxMixin.mainBox?.get(MainBoxKeys.email.name) ?? "";
    return BlocConsumer<UserProfileBloc, UserProfileState>(
      listener: (context, state) {
        if (state is SaveGarageProfileTextDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveGarageImageDataFailure) {
          showMessageDialog(context, state.error, isError: true);
        } else if (state is SaveGarageImageDataSuccess) {
          showMessageDialog(
              context, state.garageProfileUploadFileDataEntity.message);
          context.goNamed(Routes.home.name);
        }
      },
      builder: (context, state) {
        bool isButtonLoading = state is SaveGarageProfileTextDataLoading ||
            state is SaveGarageImageDataLoading;
        String location = 'Select Province';
        String community = 'Select City';

        bool authorizedAgreement = false;

        List<String> availableCommunitise = [];

        if (state is UserProfileDataState) {
          location = state.location;
          community = state.community;
          availableCommunitise = state.availableCommunitise ?? [];

          authorizedAgreement = state.authrizedCheckbox;
          termAndCondition = state.termsAndConditionsCheckbox;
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
              padding: AppSpacing.paddingH10V20,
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
                                  accountOwnerName,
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
                            bussinessLogo == null
                                ? profilePath != ""
                                    ? GestureDetector(
                                        onTap: () {
                                          SessionController()
                                              .profileApiCalltype = "Update";
                                          _pickAndShowImage(
                                              // context: context,
                                              fileType:
                                                  FileTypeKeys.bussinessLogo);
                                        },
                                        child: Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: primaryColor)),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Image.network(
                                              profilePath ?? "",
                                              height: 50,
                                              width: 50,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          SessionController()
                                              .profileApiCalltype = "Update";
                                          _pickAndShowImage(
                                              // context: context,
                                              fileType:
                                                  FileTypeKeys.bussinessLogo);
                                        },
                                        child: Image.asset(
                                          AppImages.uploadUserImage,
                                          height: 50,
                                          width: 50,
                                        ),
                                      )
                                : GestureDetector(
                                    onTap: () {
                                      SessionController().profileApiCalltype =
                                          "Update";
                                      _pickAndShowImage(
                                          // context: context,
                                          fileType: FileTypeKeys.bussinessLogo);
                                    },
                                    child: Container(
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

                                            height: 50,
                                            width: 50,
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
                        // CustomTextField(
                        //   hintText: AppLabelMobile.enterBuildingName,
                        //   suffixIcon: Image.asset(AppImages.location),
                        //   validator: ValidationHelpers().emptyStringValidator,
                        //   controller: officeBuildingController,
                        // ),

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
                                  controller: bussinessPhoneController,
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

                        ////////  ================ BUSSINESS DOCUMENTS

                        AppSpacing.height40,
                        TextWithStaric(
                          firstText: AppLabelMobile.bussinessDocuments,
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
                            DottedBorderFileUploaderMobile(
                              title: "Registration Certificate",
                              subtitle: (registrationCertificate == null &&
                                      registrationCertificatePath == null)
                                  ? AppLabelMobile.fileUploadFormats
                                  : "Upload Completed",
                              icon: AppImages.upload,

                              isFileUploaded:
                                  (registrationCertificate != null ||
                                      registrationCertificatePath != null),

                              // Button text: If no file exists -> "Select File", otherwise show "View"
                              buttonText: (registrationCertificate == null &&
                                      registrationCertificatePath == null)
                                  ? AppLabelMobile.selectFile
                                  : AppLabelMobile.view,

                              buttonBorderColor:
                                  (registrationCertificate == null &&
                                          registrationCertificatePath == null)
                                      ? appTheme
                                      : mintGreen,
                              buttonColor: (registrationCertificate == null &&
                                      registrationCertificatePath == null)
                                  ? white
                                  : mintGreen,
                              buttonTextStyle: AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                  color: registrationCertificate == null &&
                                          registrationCertificatePath == null
                                      ? appTheme
                                      : white),
                              titleTextStyle:
                                  (registrationCertificate == null &&
                                          registrationCertificatePath == null)
                                      ? AppTextStyle.displaySmall
                                      : AppTextStyle.titleSmall,

                              // "View" button functionality (only appears when a file exists)
                              onButtonPressed: () {
                                if (registrationCertificate != null) {
                                  showFilePreview(
                                    context: context,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                    file: registrationCertificate,
                                  );
                                } else if (registrationCertificatePath ==
                                        null ||
                                    registrationCertificatePath == "") {
                                  _pickAndShowImage(
                                      fileType:
                                          FileTypeKeys.registrationCertificate,
                                      allowedExtensions: FileExtensions.pdf);
                                } else if (registrationCertificatePath !=
                                    null) {
                                  FilePreviewServiceDia.previewFile(
                                    context: context,
                                    fileUrl: registrationCertificatePath ?? "",
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                  );
                                }
                              },

                              // "Select File" button (Always available for selecting a new file)
                              onChangedFileButtonPressed: () {
                                _pickAndShowImage(
                                    fileType:
                                        FileTypeKeys.registrationCertificate,
                                    allowedExtensions: FileExtensions.pdf);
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
                              pickedExpiryDate:
                                  formatDate(registrationCertificateExpiry),
                            ),
                            AppSpacing.height10,
                            DottedBorderFileUploaderMobile(
                              title: "Proof Of Location",
                              subtitle: (proofOfLocation == null &&
                                      proofOfLocationPath == null)
                                  ? AppLabelMobile.fileUploadFormats
                                  : "Upload Completed",
                              icon: AppImages.upload,

                              isFileUploaded: (proofOfLocation != null ||
                                  proofOfLocationPath != null),

                              // Button text: If no file exists -> "Select File", otherwise show "View"
                              buttonText: (proofOfLocation == null &&
                                      proofOfLocationPath == null)
                                  ? AppLabelMobile.selectFile
                                  : AppLabelMobile.view,

                              buttonBorderColor: (proofOfLocation == null &&
                                      proofOfLocationPath == null)
                                  ? appTheme
                                  : mintGreen,
                              buttonColor: (proofOfLocation == null &&
                                      proofOfLocationPath == null)
                                  ? white
                                  : mintGreen,
                              buttonTextStyle: AppTextStyle.bodySmall.copyWith(
                                  fontSize: 10,
                                  color: proofOfLocation == null &&
                                          proofOfLocationPath == null
                                      ? appTheme
                                      : white),
                              titleTextStyle: (proofOfLocation == null &&
                                      proofOfLocationPath == null)
                                  ? AppTextStyle.displaySmall
                                  : AppTextStyle.titleSmall,

                              // "View" button functionality (only appears when a file exists)
                              onButtonPressed: () {
                                if (proofOfLocation != null) {
                                  showFilePreview(
                                    context: context,
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                    file: proofOfLocation,
                                  );
                                } else if (proofOfLocationPath == null ||
                                    proofOfLocationPath == "") {
                                  _pickAndShowImage(
                                      fileType: FileTypeKeys.proofOfLocation,
                                      allowedExtensions: FileExtensions.pdf);
                                } else if (proofOfLocationPath != null) {
                                  FilePreviewServiceDia.previewFile(
                                    context: context,
                                    fileUrl: proofOfLocationPath ?? "",
                                    scaffoldMessenger:
                                        ScaffoldMessenger.of(context),
                                  );
                                }
                              },

                              // "Select File" button (Always available for selecting a new file)
                              onChangedFileButtonPressed: () {
                                _pickAndShowImage(
                                    fileType: FileTypeKeys.proofOfLocation,
                                    allowedExtensions: FileExtensions.pdf);
                              },

                              onPickDateOnpressed: () {
                                selectExpiryDate(
                                  context,
                                  proofOfLocationExpiry,
                                  (selectedDate) {
                                    setState(() {
                                      proofOfLocationExpiry = selectedDate;
                                    });
                                  },
                                );
                              },
                              pickedExpiryDate:
                                  formatDate(proofOfLocationExpiry),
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
                                  SessionController().garageId =
                                      firstGarageProfile?.graId ?? "";

                                  Future.delayed(
                                      const Duration(milliseconds: 1));

                                  ProfileServiceGarage(
                                    callType: "Update",
                                    context: context,
                                    firstNameController: firstNameController,
                                    lastNameController: lastNameController,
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
                                    authorizedAgreement: authorizedAgreement,
                                    bussinessCountryCode:
                                        bussinessCountryCode.toString(),
                                    bussinessPhone:
                                        bussinessPhoneController.text,
                                    bussinessName: bussineesNameController.text,
                                    filePicker: _filePicker,
                                    formKey: formKey,
                                  ).submitProfileData();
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
