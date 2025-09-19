import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:picksapart/core/helper/file_picker_helper/file_picker.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/utils/show_message_dialogue.dart';
import 'package:picksapart/features/common/user-profile/presentation/bloc/user_profile_bloc.dart';

class ProfileService {
  final BuildContext context;
  final TextEditingController? firstNameController;
  final TextEditingController? lastNameController;
  final TextEditingController? accountOwnerEmailController;
  final TextEditingController? accountOwnerPhoneController;
  final TextEditingController? officeBuildingController;
  final TextEditingController? bussinessEmailAddressController;
  final TextEditingController? ownerIdNumberController;
  final TextEditingController? ownerFullNameController;
  final TextEditingController? statePositionRelationController;
  //  final TextEditingController? bussinessNameController;
  final String? location;
  final String? community;
  final bool? termAndCondition;
  final String? businessName;

  final String? proofOfAddressExpiryBusinessOwner;
  final String? taxRegistrationExpiryBusinessOwner;
  final String? tradeLicenseExpiryBusinessOwner;
  final String? emiratesIdFrontExpiryAccountOwner;
  final String? emiratesIdFrontExpiryBusinessOwner;
  final String? passportExpiryBusinessOwner;
  final bool? isOwner;
  final bool? isNotOwner;
  final bool? authorizedAgreement;
  final String? bussinessCountryCode;
  final String? bussinessPhone;
  final FilePickerPlatform filePicker;
  final GlobalKey<FormState> formKey;
  final String callType;

  final String address;

  ProfileService(
      {required this.context,
      this.firstNameController,
      this.lastNameController,
      this.accountOwnerEmailController,
      this.accountOwnerPhoneController,
      this.officeBuildingController,
      this.bussinessEmailAddressController,
      this.ownerIdNumberController,
      this.ownerFullNameController,
      this.statePositionRelationController,
      this.businessName,
      this.isNotOwner,
      // this.bussinessNameController,
      this.location,
      this.community,
      this.termAndCondition,
      this.proofOfAddressExpiryBusinessOwner,
      this.taxRegistrationExpiryBusinessOwner,
      this.tradeLicenseExpiryBusinessOwner,
      this.emiratesIdFrontExpiryAccountOwner,
      this.emiratesIdFrontExpiryBusinessOwner,
      this.passportExpiryBusinessOwner,
      this.isOwner,
      this.authorizedAgreement,
      this.bussinessCountryCode,
      this.bussinessPhone,
      required this.formKey,
      required this.filePicker,
      required this.callType,
      required this.address});

  bool _validateInputs() {
    if ((location == null || location == 'Select Province') &&
        (community == null || community == 'Select City')) {
      showMessageDialog(context, "Please Select Province and City",
          isWarning: true);
      return false;
    }

    if (officeBuildingController?.text.isEmpty ?? true) {
      showMessageDialog(context, "Please Select Location", isWarning: true);
      return false;
    }

    if (termAndCondition == false) {
      showMessageDialog(context, "Please Select Terms and Conditions Checkbox",
          isWarning: true);
      return false;
    }

    // ========================== VALIDATION FOR CHECKING GARAGE DOCS

    if (callType != "update") {
      List<String> profileFileNames =
          filePicker.profileFiles.map((file) => file.name).toList();

      bool hasTradeLicense =
          profileFileNames.any((fileName) => fileName.startsWith("Trad_"));
      if (!hasTradeLicense) {
        showMessageDialog(context, "Please upload Trade License",
            isWarning: true);
        return false;
      }

      bool hasTaxDocument =
          profileFileNames.any((fileName) => fileName.startsWith("Tax_"));
      bool hasProofDocument =
          profileFileNames.any((fileName) => fileName.startsWith("Proof_"));

      if (!hasTaxDocument) {
        showMessageDialog(context, "Please upload Tax Certificate Document",
            isWarning: true);
        return false;
      }

      if (!hasProofDocument) {
        showMessageDialog(context, "Please upload Proof of Business Document",
            isWarning: true);
        return false;
      }
    }

    return true;
  }

  void _prepareFilesForUpload() {
    filePicker.populateAccountFiles();
    filePicker.populateProfileFiles();
  }

  void submitProfileData() {
    _prepareFilesForUpload();

    if (!_validateInputs()) return;

    if (formKey.currentState!.validate()) {
      String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";

      context.read<UserProfileBloc>().add(
            SaveVendorProfileDataEvent(
                firstName: firstNameController?.text ?? "",
                lastName: lastNameController?.text ?? "",
                location: location ?? "",
                lattitude: SessionController().lat.toString(),
                businessName: businessName ?? "",
                longitude: SessionController().lang.toString(),
                accountType: "Vendor",
                community: community ?? "",
                officialEmail: bussinessEmailAddressController?.text ?? "",
                officialPhone: "$bussinessCountryCode$bussinessPhone",
                ownerIdNumber: ownerIdNumberController?.text ?? "",
                ownerIdFullName: ownerFullNameController?.text ?? "",
                statePosition: statePositionRelationController?.text ?? "",
                isOwner: isOwner ?? false,
                admitNotOwner: isNotOwner ?? false,
                accountOwnerPhone: accountOwnerPhoneController?.text ?? "",
                accountID: accId,
                accountFiles: filePicker.accountFiles,
                profileFiles: filePicker.profileFiles,
                protocolType: 'Vendor',
                protocolTime: DateTime.now(),
                proofExpiryDate: proofOfAddressExpiryBusinessOwner ?? "",
                taxExpiryDate: taxRegistrationExpiryBusinessOwner ?? "",
                tradeExpiryDate: tradeLicenseExpiryBusinessOwner ?? "",
                authPersonExpiryDate: emiratesIdFrontExpiryAccountOwner ?? "",
                empExpiryDate: emiratesIdFrontExpiryBusinessOwner ?? "",
                passportExpiryDate: passportExpiryBusinessOwner ?? "",
                callType: callType,
                address: address),
          );
    }
  }
}

////////// PROFILE SERVICE GARAGE

class ProfileServiceGarage {
  final BuildContext context;
  final TextEditingController? firstNameController;
  final TextEditingController? lastNameController;
  final TextEditingController? accountOwnerEmailController;
  final TextEditingController? accountOwnerPhoneController;
  final TextEditingController? officeBuildingController;
  final TextEditingController? bussinessEmailAddressController;
  final TextEditingController? ownerFullNameController;
  final String? location;
  final String? community;
  final bool? termAndCondition;
  final String? proofOfLocationExpiry;
  final String? registrationCertificateExpiry;
  final String? passportExpiryBusinessOwner;
  final bool? isOwner;
  final bool? authorizedAgreement;
  final String? bussinessCountryCode;
  final String? bussinessPhone;

  final String? bussinessName;
  final String callType;
  final FilePickerPlatform filePicker;
  final GlobalKey<FormState> formKey;

  ProfileServiceGarage(
      {required this.context,
      this.firstNameController,
      this.lastNameController,
      this.accountOwnerEmailController,
      this.accountOwnerPhoneController,
      this.officeBuildingController,
      this.bussinessEmailAddressController,
      this.ownerFullNameController,
      this.location,
      this.community,
      this.termAndCondition,
      this.proofOfLocationExpiry,
      this.registrationCertificateExpiry,
      this.passportExpiryBusinessOwner,
      this.isOwner,
      this.authorizedAgreement,
      this.bussinessCountryCode,
      this.bussinessPhone,
      required this.formKey,
      this.bussinessName,
      required this.filePicker,
      this.callType = ""});

  bool _validateInputs() {
    if ((location == null || location == 'Select Province') &&
        (community == null || community == 'Select City')) {
      showMessageDialog(context, "Please Select Province and City",
          isWarning: true);
      return false;
    }

    if (termAndCondition == false) {
      showMessageDialog(context, "Please Select Authorized agreement Checkbox",
          isWarning: true);
      return false;
    }

    if (officeBuildingController?.text.isEmpty ?? true) {
      showMessageDialog(context, "Please Select Garage Location",
          isWarning: true);
      return false;
    }

    // Skip file validation if callType is "Update"
    if (callType != "Update") {
      // ========================== VALIDATION FOR CHECKING GARAGE DOCS

      // List<String> accountFileNames =
      //     filePicker.profileFilesGarage.map((file) => file.name).toList();
      List<String> profileFileNames =
          filePicker.profileFilesGarage.map((file) => file.name).toList();

      bool hasProfilePicture =
          profileFileNames.any((fileName) => fileName.startsWith("B_Profile_"));
      if (!hasProfilePicture) {
        showMessageDialog(context, "Please upload Business Profile Picture",
            isWarning: true);
        return false;
      }

      bool hasRegistrationCertificate = profileFileNames
          .any((fileName) => fileName.startsWith("Registration_Certificate_"));
      bool hasProofOfLocation = profileFileNames
          .any((fileName) => fileName.startsWith("Proof_of_Location_"));

      if (!hasRegistrationCertificate) {
        showMessageDialog(
            context, "Please upload Registration Certificate Document ",
            isWarning: true);
        return false;
      }

      if (!hasProofOfLocation) {
        showMessageDialog(context, "Please upload Proof of Location Document",
            isWarning: true);
        return false;
      }
    }

    return true;
  }

  void _prepareFilesForUpload() {
    // filePicker.populateAccountFilesGarege();
    filePicker.populateProfileFilesGarage();
  }

  void submitProfileData() {
    _prepareFilesForUpload();

    if (!_validateInputs()) return;

    if (formKey.currentState!.validate()) {
      String accId = MainBoxMixin.mainBox?.get(MainBoxKeys.accId.name) ?? "";

      context.read<UserProfileBloc>().add(
            SaveGarageProfileDataEvent(
                accId: accId,
                firstName: firstNameController?.text ?? "",
                lastName: lastNameController?.text ?? "",
                email: accountOwnerEmailController?.text ?? "",
                phone: accountOwnerPhoneController?.text ?? "",
                garageEmail: bussinessEmailAddressController?.text ?? "",
                businessPhone: "$bussinessCountryCode$bussinessPhone",
                garageName: bussinessName ?? "",
                accountType: "Garage",
                location: location ?? "",
                long: SessionController().lang.toString(),
                lat: SessionController().lat.toString(),
                garageLocation: officeBuildingController?.text ?? "",
                country: community ?? "",
                address: "",
                iAgreeToTerms: termAndCondition == true ? 1 : 0,
                accountFiles: filePicker.accountFilesGarage,
                profileFiles: filePicker.profileFilesGarage,
                protocolType: "Garage",
                protocolTime: DateTime.now(),
                proofOfLocationExpiry: proofOfLocationExpiry ?? "",
                registrationCertificateExpiry:
                    registrationCertificateExpiry ?? "",
                callType: callType),
          );
    }
  }
}
