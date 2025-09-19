// ignore_for_file: must_be_immutable

part of 'user_profile_bloc.dart';

sealed class UserProfileState extends Equatable {
  const UserProfileState();

  @override
  List<Object> get props => [];
}

class UserProfileInitial extends UserProfileState {}

//===============  Save Profile Data State  vendor

class SaveVendorProfileDataLoading extends UserProfileState {}

class SaveVendorProfileDataSuccess extends UserProfileState {
  VendorProfileTextDataEntity profileTextDataResponse;

  SaveVendorProfileDataSuccess({required this.profileTextDataResponse});

  @override
  List<Object> get props => [profileTextDataResponse];
}

class SaveVendorProfileDataFailure extends UserProfileState {
  final String error;

  const SaveVendorProfileDataFailure({required this.error});

  @override
  List<Object> get props => [error];
}

//===============  Save Profile File Data State  vendor
class SaveVendorProfileImageDataLoading extends UserProfileState {}

class SaveVendorProfileImageDataSuccess extends UserProfileState {
  final VendorProfileFileDataEntity profileFileDataResponse;

  const SaveVendorProfileImageDataSuccess(
      {required this.profileFileDataResponse});

  @override
  List<Object> get props => [profileFileDataResponse];
}

class SaveVendorProfileImageDataFailure extends UserProfileState {
  final String error;

  const SaveVendorProfileImageDataFailure({required this.error});

  @override
  List<Object> get props => [error];
}

//===============  UserProfileDataState

class UserProfileDataState extends UserProfileState {
  final String location;
  final String community;
  final List<String>? availableCommunitise;
  final bool isOwner;
  final bool isNotOwner;
  final bool authrizedCheckbox;
  final bool termsAndConditionsCheckbox;

  // Add the fields for storing files
  final PlatformFile? emiratesIdFrontFileAccountOwner;
  final PlatformFile? emiratesIdBackFileAccountOwner;
  final PlatformFile? passportFileAccountOwner;
  final PlatformFile? emiratesIdFrontFileBusinessOwner;
  final PlatformFile? emiratesIdBackFileBusinessOwner;
  final PlatformFile? passportFileBusinessOwner;
  final PlatformFile? tradeLicenseFileBusinessOwner;
  final PlatformFile? taxRegistrationFileBusinessOwner;
  final PlatformFile? proofOfAddressFileBusinessOwner;
  // Profile Pic And Bussiness Logo
  final PlatformFile? userProfilePicture;
  final PlatformFile? bussinessLogo;

  const UserProfileDataState({
    this.location = 'Select Province',
    this.community = 'Select City',
    this.availableCommunitise,
    this.isOwner = false,
    this.isNotOwner = false,
    this.authrizedCheckbox = false,
    this.termsAndConditionsCheckbox = false,

    // Initialize the files as null
    this.emiratesIdFrontFileAccountOwner,
    this.emiratesIdBackFileAccountOwner,
    this.passportFileAccountOwner,
    this.emiratesIdFrontFileBusinessOwner,
    this.emiratesIdBackFileBusinessOwner,
    this.passportFileBusinessOwner,
    this.tradeLicenseFileBusinessOwner,
    this.taxRegistrationFileBusinessOwner,
    this.proofOfAddressFileBusinessOwner,

    // Profile Pic And Bussiness Logo
    this.bussinessLogo,
    this.userProfilePicture,
  });

  UserProfileDataState copyWith({
    String? location,
    String? community,
    List<String>? availableCommunitise,
    bool? isOwner,
    bool? isNotOwner,
    bool? authrizedCheckbox,
    bool? termsAndConditionsCheckbox,
// Add the fields for storing files
    final PlatformFile? emiratesIdFrontFileAccountOwner,
    final PlatformFile? emiratesIdBackFileAccountOwner,
    final PlatformFile? passportFileAccountOwner,
    final PlatformFile? emiratesIdFrontFileBusinessOwner,
    final PlatformFile? emiratesIdBackFileBusinessOwner,
    final PlatformFile? passportFileBusinessOwner,
    final PlatformFile? tradeLicenseFileBusinessOwner,
    final PlatformFile? taxRegistrationFileBusinessOwner,
    final PlatformFile? proofOfAddressFileBusinessOwner,

    // Profile Pic And Bussiness Logo
    final PlatformFile? userProfilePicture,
    final PlatformFile? bussinessLogo,
  }) {
    return UserProfileDataState(
      location: location ?? this.location,
      community: community ?? this.community,
      availableCommunitise: availableCommunitise ?? this.availableCommunitise,
      isOwner: isOwner ?? this.isOwner,
      isNotOwner: isNotOwner ?? this.isNotOwner,
      authrizedCheckbox: authrizedCheckbox ?? this.authrizedCheckbox,
      termsAndConditionsCheckbox:
          termsAndConditionsCheckbox ?? this.termsAndConditionsCheckbox,
      emiratesIdFrontFileAccountOwner: emiratesIdFrontFileAccountOwner ??
          this.emiratesIdFrontFileAccountOwner,
      emiratesIdBackFileAccountOwner:
          emiratesIdBackFileAccountOwner ?? this.emiratesIdBackFileAccountOwner,
      passportFileAccountOwner:
          passportFileAccountOwner ?? this.passportFileAccountOwner,
      emiratesIdFrontFileBusinessOwner: emiratesIdFrontFileBusinessOwner ??
          this.emiratesIdFrontFileBusinessOwner,
      emiratesIdBackFileBusinessOwner: emiratesIdBackFileBusinessOwner ??
          this.emiratesIdBackFileBusinessOwner,
      passportFileBusinessOwner:
          passportFileBusinessOwner ?? this.passportFileBusinessOwner,
      tradeLicenseFileBusinessOwner:
          tradeLicenseFileBusinessOwner ?? this.tradeLicenseFileBusinessOwner,
      taxRegistrationFileBusinessOwner: taxRegistrationFileBusinessOwner ??
          this.taxRegistrationFileBusinessOwner,
      proofOfAddressFileBusinessOwner: proofOfAddressFileBusinessOwner ??
          this.proofOfAddressFileBusinessOwner,
      userProfilePicture: userProfilePicture ?? this.userProfilePicture,
      bussinessLogo: bussinessLogo ?? this.bussinessLogo,
    );
  }

  @override
  List<Object> get props => [
        location,
        community,
        availableCommunitise ?? [],
        isOwner,
        isNotOwner,
        authrizedCheckbox,
        termsAndConditionsCheckbox,
        emiratesIdFrontFileAccountOwner ?? '',
        emiratesIdBackFileAccountOwner ?? '',
        passportFileAccountOwner ?? '',
        emiratesIdFrontFileBusinessOwner ?? '',
        emiratesIdBackFileBusinessOwner ?? '',
        passportFileBusinessOwner ?? '',
        tradeLicenseFileBusinessOwner ?? '',
        taxRegistrationFileBusinessOwner ?? '',
        proofOfAddressFileBusinessOwner ?? '',
        userProfilePicture ?? "",
        bussinessLogo ?? "",
      ];
}

// ============================= GARAGE

class SaveGarageProfileTextDataLoading extends UserProfileState {}

class SaveGarageProfileTextDataSuccess extends UserProfileState {
  GarageProfileEntity garageProfileEntity;

  SaveGarageProfileTextDataSuccess({required this.garageProfileEntity});

  @override
  List<Object> get props => [garageProfileEntity];
}

class SaveGarageProfileTextDataFailure extends UserProfileState {
  final String error;

  const SaveGarageProfileTextDataFailure({required this.error});

  @override
  List<Object> get props => [error];
}

// ====================  SAVE GARAGE IMAGES

class SaveGarageImageDataLoading extends UserProfileState {}

class SaveGarageImageDataSuccess extends UserProfileState {
  final GarageProfileUploadFileDataEntity garageProfileUploadFileDataEntity;

  const SaveGarageImageDataSuccess(
      {required this.garageProfileUploadFileDataEntity});

  @override
  List<Object> get props => [garageProfileUploadFileDataEntity];
}

class SaveGarageImageDataFailure extends UserProfileState {
  final String error;

  const SaveGarageImageDataFailure({required this.error});

  @override
  List<Object> get props => [error];
}

// ================= GET GARAGE PROFILES

class GetGarageProfilesLoading extends UserProfileState {}

class GetGarageProfilesSuccess extends UserProfileState {
  final GarageProfilesEntity garageProfilesEntity;

  const GetGarageProfilesSuccess({required this.garageProfilesEntity});

  @override
  List<Object> get props => [garageProfilesEntity];
}

class GetGarageProfilesFailure extends UserProfileState {
  final String error;

  const GetGarageProfilesFailure({required this.error});

  @override
  List<Object> get props => [error];
}

// ================= NORMAL USER PROFILE UPDATE =================

class UpdateNormalUserProfileLoading extends UserProfileState {}

class UpdateNormalUserProfileSuccess extends UserProfileState {
  final String message;

  const UpdateNormalUserProfileSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class UpdateNormalUserProfileFailure extends UserProfileState {
  final String error;

  const UpdateNormalUserProfileFailure({required this.error});

  @override
  List<Object> get props => [error];
}

///. save user profile data state notmal user image data
///
///
class SaveNormalUserImageDataLoading extends UserProfileState {}

class SaveNormalUserImageDataSuccess extends UserProfileState {
  final GarageProfileUploadFileDataEntity normalUserProfileImageData;

  const SaveNormalUserImageDataSuccess(
      {required this.normalUserProfileImageData});

  @override
  List<Object> get props => [normalUserProfileImageData];
}

class SaveNormalUserImageDataFailure extends UserProfileState {
  final String error;

  const SaveNormalUserImageDataFailure({required this.error});

  @override
  List<Object> get props => [error];
}
