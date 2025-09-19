// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
part of 'user_profile_bloc.dart';

sealed class UserProfileEvent extends Equatable {
  const UserProfileEvent();

  @override
  List<Object> get props => [];
}

final class LocationChanged extends UserProfileEvent {
  final String location;

  const LocationChanged(this.location);

  @override
  List<Object> get props => [location];
}

final class CommunityChanged extends UserProfileEvent {
  final String community;

  const CommunityChanged(this.community);

  @override
  List<Object> get props => [community];
}

//////// for bussiness owner is he is owner or notclass OwnerCheckboxToggled extends UserProfileEvent {
class OwnerCheckboxToggled extends UserProfileEvent {
  final bool isOwner;

  const OwnerCheckboxToggled(this.isOwner);

  @override
  List<Object> get props => [isOwner];
}

class NotOwnerCheckboxToggled extends UserProfileEvent {
  final bool isNotOwner;

  const NotOwnerCheckboxToggled(this.isNotOwner);

  @override
  List<Object> get props => [isNotOwner];
}

////////  PRIVACY POLICY AND TERM AND CONDITION CHECKBOX
final class AuthorizedPolicyCheckBoxEvent extends UserProfileEvent {}

final class TermAndConditionsChecBoxEvent extends UserProfileEvent {}

//=============== for picking files
class PickFileEvent extends UserProfileEvent {
  final String fileType;
  final PlatformFile? fileBytes;

  const PickFileEvent({required this.fileType, required this.fileBytes});

  @override
  List<Object> get props => [fileType, fileBytes!];
}

// =====================  CALLING API TO SAVE VENDOR PROFILE TEXT DATA

class SaveVendorProfileDataEvent extends UserProfileEvent {
  String firstName;
  String lastName;
  String location;
  String lattitude;
  String longitude;
  String accountType;
  String businessName;
  String community;
  String officialEmail;
  String officialPhone;
  String ownerIdNumber;
  String ownerIdFullName;
  String statePosition;
  bool isOwner;
  bool admitNotOwner;
  String accountOwnerPhone;
  String accountID;
  String callType;
  String address;

  // Uint8List accountZipBytes;
  // Uint8List profileZipBytes;

  List<PlatformFile> accountFiles;
  List<PlatformFile> profileFiles;
  String? protocolType;
  DateTime? protocolTime;
  String? proofExpiryDate;
  String? taxExpiryDate;
  String? tradeExpiryDate;
  String? authPersonExpiryDate;
  String? empExpiryDate;
  String? passportExpiryDate;

  SaveVendorProfileDataEvent(
      {required this.firstName,
      required this.lastName,
      required this.location,
      required this.lattitude,
      required this.longitude,
      required this.businessName,
      required this.accountType,
      required this.community,
      required this.officialEmail,
      required this.officialPhone,
      required this.ownerIdNumber,
      required this.ownerIdFullName,
      required this.statePosition,
      required this.isOwner,
      required this.admitNotOwner,
      required this.accountOwnerPhone,
      required this.accountID,
      required this.accountFiles,
      required this.profileFiles,
      required this.protocolType,
      required this.protocolTime,
      required this.proofExpiryDate,
      required this.taxExpiryDate,
      required this.tradeExpiryDate,
      required this.authPersonExpiryDate,
      required this.empExpiryDate,
      required this.passportExpiryDate,
      required this.callType,
      required this.address});

  @override
  List<Object> get props => [
        firstName,
        lastName,
        location,
        accountType,
        businessName,
        lattitude,
        longitude,
        community,
        officialEmail,
        officialPhone,
        ownerIdNumber,
        ownerIdFullName,
        statePosition,
        isOwner,
        admitNotOwner,
        accountOwnerPhone,
        accountID,
        accountFiles,
        profileFiles,
        address,
      ];
}

///   ADD GARAGE PROFILE DATA

class SaveGarageProfileDataEvent extends UserProfileEvent {
  String accId;
  String firstName;
  String lastName;
  String email;
  String phone;
  String garageEmail;
  String businessPhone;
  String garageName;
  String accountType;
  String location;
  String long;
  String lat;
  String garageLocation;
  String country;
  String address;
  int iAgreeToTerms;
  String callType;

  // =======

  List<PlatformFile> accountFiles;
  List<PlatformFile> profileFiles;
  String? protocolType;
  DateTime? protocolTime;
  String? registrationCertificateExpiry;
  String? proofOfLocationExpiry;

  SaveGarageProfileDataEvent(
      {required this.accId,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.phone,
      required this.garageEmail,
      required this.businessPhone,
      required this.garageName,
      required this.accountType,
      required this.location,
      required this.long,
      required this.lat,
      required this.garageLocation,
      required this.country,
      required this.address,
      required this.iAgreeToTerms,
      required this.callType,

      //==============

      required this.accountFiles,
      required this.profileFiles,
      required this.protocolType,
      required this.protocolTime,
      required this.proofOfLocationExpiry,
      required this.registrationCertificateExpiry});

  @override
  List<Object> get props => [
        accId,
        firstName,
        lastName,
        email,
        phone,
        garageEmail,
        businessPhone,
        garageName,
        accountType,
        location,
        long,
        lat,
        garageLocation,
        country,
        address,
        iAgreeToTerms,
        callType,
        // =============

        accountFiles,
        profileFiles,
      ];
}

/// ================ GETTING GARAGE PROFILE ==================
class GetGarageProfileEvent extends UserProfileEvent {
  String accountId;
  String? garageId;
  GetGarageProfileEvent({
    required this.accountId,
    this.garageId,
  });
}

/// EVENZT FOR GETTING CURRENT PROFILE NAME
///
class SetSelectedProfileNameEvent extends UserProfileEvent {
  final String profileName;

  const SetSelectedProfileNameEvent(this.profileName);

  @override
  List<Object> get props => [profileName];
}

/// EVENT FOR UPDATING NORMAL USER PROFILE
class UpdateNormalUserProfileEvent extends UserProfileEvent {
  final String accId;
  final String firstName;
  final String lastName;
  final String phone;
  final String email;
  String? protocolType;
  DateTime? protocolTime;
  String? registrationCertificateExpiry;
  String? proofOfLocationExpiry;
  final PlatformFile? userProfileImage;

  UpdateNormalUserProfileEvent(
      {required this.accId,
      required this.firstName,
      required this.lastName,
      required this.phone,
      required this.email,
      this.protocolTime,
      this.protocolType,
      this.proofOfLocationExpiry,
      this.registrationCertificateExpiry,
      required this.userProfileImage});

  @override
  List<Object> get props => [accId, firstName, lastName, phone];
}

///. SAVE NORMAL USER PROFILE DATA IMAGES
class UpdateNormalUserProfileImageDataEvent extends UserProfileEvent {
  final List<PlatformFile> accountFiles;
  final Map<String, String> protocolJson;
  final Map<String, String> fileExpiryJson;

  const UpdateNormalUserProfileImageDataEvent({
    required this.accountFiles,
    required this.protocolJson,
    required this.fileExpiryJson,
  });

  @override
  List<Object> get props => [
        accountFiles,
        protocolJson,
        fileExpiryJson,
      ];
}
