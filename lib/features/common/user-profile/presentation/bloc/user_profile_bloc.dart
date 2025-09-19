// ignore_for_file: avoid_print, unused_element, unused_field, unused_local_variable

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:picksapart/core/constant/accout_helpers.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/services/hive/main_box.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_upload_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/vendor/vendor_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/add_gara_text_data_use_case.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/garage_profile_file_data_use_case.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/garage_profiles_usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/update_normal_profile_image_use_case.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/update_normal_user_profile_usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/user_profile_file_data_use_case.dart';
import 'package:picksapart/features/common/user-profile/domain/use_cases/user_profile_text_data_use_case.dart';

part 'user_profile_event.dart';
part 'user_profile_state.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final UserProfileTextDataUseCase _userProfileTextDataUseCase;
  final UserProfileFileDataUseCase _userProfileFileDataUseCase;

  final GarageProfileTextDataUseCase _garageProfileTextDataUseCase;
  final GarageProfileFileDataUseCase _garageProfileFileDataUseCase;

  final GarageProfilesUseCase _garageProfilesUseCase;

  final UpdateNormalUserProfileUseCase _normalUserProfileUseCase;

  final UpdateNormalProfileImageUseCase _normalProfileImageUseCase;

  String? _fileName;

  UserProfileBloc(
      {required UserProfileTextDataUseCase userProfileTextDataUseCase,
      required UserProfileFileDataUseCase userProfileFileDataUseCase,
      required GarageProfileTextDataUseCase garageProfileTextDataUseCase,
      required GarageProfileFileDataUseCase garageProfileFileDataUseCase,
      required UpdateNormalUserProfileUseCase normalUserProfileUseCase,
      required GarageProfilesUseCase garageProfilesUseCase,
      required UpdateNormalProfileImageUseCase normalProfileImageUseCase})
      : _userProfileTextDataUseCase = userProfileTextDataUseCase,
        _userProfileFileDataUseCase = userProfileFileDataUseCase,
        _garageProfileTextDataUseCase = garageProfileTextDataUseCase,
        _garageProfileFileDataUseCase = garageProfileFileDataUseCase,
        _garageProfilesUseCase = garageProfilesUseCase,
        _normalUserProfileUseCase = normalUserProfileUseCase,
        _normalProfileImageUseCase = normalProfileImageUseCase,
        super(UserProfileInitial()) {
    on<LocationChanged>(_onLocationChanged);
    on<CommunityChanged>(_onCommunityChanged);
    on<OwnerCheckboxToggled>(_onOwnerCheckboxToggled);
    on<NotOwnerCheckboxToggled>(_onNotOwnerCheckboxToggled);
    on<AuthorizedPolicyCheckBoxEvent>(_onToggleCheckbox1);
    on<TermAndConditionsChecBoxEvent>(_onToggleCheckbox2);
    //  on<PickFileEvent>(_onPickFile);
    on<SaveVendorProfileDataEvent>(_saveVendorProfileData);
    on<SaveGarageProfileDataEvent>(_saveGarageProfileData);

    on<GetGarageProfileEvent>(_getGaraProfile);
    on<UpdateNormalUserProfileEvent>(_updateNormalUserProfile);
    // on<UpdateNormalUserProfileImageDataEvent>(
    //     _updateNormalUserProfileImagesData);
  }

  void _onLocationChanged(
    LocationChanged event,
    Emitter<UserProfileState> emit,
  ) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();

    List<String> availableCommunities = [];

    switch (event.location) {
      case 'Alberta':
        availableCommunities = [
          'Edmonton',
          'Calgary',
          'Red Deer',
          'Lethbridge',
          'Medicine Hat',
          'Grande Prairie',
        ];
        break;

      case 'British Columbia':
        availableCommunities = [
          'Victoria',
          'Vancouver',
          'Surrey',
          'Burnaby',
          'Richmond',
          'Kelowna',
          'Kamloops',
        ];
        break;

      case 'Manitoba':
        availableCommunities = [
          'Winnipeg',
          'Brandon',
          'Steinbach',
          'Thompson',
          'Portage la Prairie',
        ];
        break;

      case 'New Brunswick':
        availableCommunities = [
          'Fredericton',
          'Saint John',
          'Moncton',
          'Bathurst',
          'Miramichi',
        ];
        break;

      case 'Newfoundland and Labrador':
        availableCommunities = [
          'St. John\'s',
          'Mount Pearl',
          'Corner Brook',
          'Gander',
          'Happy Valley-Goose Bay',
        ];
        break;

      case 'Nova Scotia':
        availableCommunities = [
          'Halifax',
          'Sydney',
          'Dartmouth',
          'Truro',
          'New Glasgow',
        ];
        break;

      case 'Ontario':
        availableCommunities = [
          'Toronto',
          'Ottawa',
          'Mississauga',
          'Brampton',
          'Hamilton',
          'London',
          'Kitchener',
          'Windsor',
          'Markham',
          'Vaughan',
        ];
        break;

      case 'Prince Edward Island':
        availableCommunities = [
          'Charlottetown',
          'Summerside',
          'Montague',
          'Souris',
          'Alberton',
        ];
        break;

      case 'Quebec':
        availableCommunities = [
          'Quebec City',
          'Montreal',
          'Laval',
          'Gatineau',
          'Sherbrooke',
          'Trois-Rivières',
        ];
        break;

      case 'Saskatchewan':
        availableCommunities = [
          'Regina',
          'Saskatoon',
          'Prince Albert',
          'Moose Jaw',
          'Yorkton',
        ];
        break;

      case 'Northwest Territories':
        availableCommunities = [
          'Yellowknife',
          'Hay River',
          'Inuvik',
          'Fort Smith',
        ];
        break;

      case 'Nunavut':
        availableCommunities = [
          'Iqaluit',
          'Rankin Inlet',
          'Arviat',
          'Cambridge Bay',
        ];
        break;

      case 'Yukon':
        availableCommunities = [
          'Whitehorse',
          'Dawson City',
          'Watson Lake',
          'Haines Junction',
        ];
        break;

      default:
        availableCommunities = [];
    }

    emit(currentState.copyWith(
      location: event.location,
      availableCommunitise: availableCommunities,
      community: 'Select City', // Reset community when location changes
    ));
  }

  void _onCommunityChanged(
      CommunityChanged event, Emitter<UserProfileState> emit) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();

    emit(currentState.copyWith(
      community: event.community,
    ));
  }

  void _onOwnerCheckboxToggled(
      OwnerCheckboxToggled event, Emitter<UserProfileState> emit) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();
    emit(currentState.copyWith(
      isOwner: event.isOwner,
      isNotOwner: !event.isOwner, // Automatically toggle the other checkbox
    ));
  }

  void _onNotOwnerCheckboxToggled(
      NotOwnerCheckboxToggled event, Emitter<UserProfileState> emit) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();
    emit(currentState.copyWith(
      isNotOwner: event.isNotOwner,
      isOwner: !event.isNotOwner,
    ));
  }

  void _onToggleCheckbox1(
      AuthorizedPolicyCheckBoxEvent event, Emitter<UserProfileState> emit) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();
    emit(currentState.copyWith(
      authrizedCheckbox: !currentState.authrizedCheckbox,
    ));
  }

  void _onToggleCheckbox2(
      TermAndConditionsChecBoxEvent event, Emitter<UserProfileState> emit) {
    final currentState = state is UserProfileDataState
        ? state as UserProfileDataState
        : const UserProfileDataState();
    emit(currentState.copyWith(
      termsAndConditionsCheckbox: !currentState.termsAndConditionsCheckbox,
    ));
  }

  // =====================  CALLING API TO SAVE VENDOR PROFILE TEXT DATA

  Future<void> _saveVendorProfileData(
      SaveVendorProfileDataEvent event, Emitter<UserProfileState> emit) async {
    emit(SaveVendorProfileDataLoading());

    final result = await _userProfileTextDataUseCase(
        VendorProfileTextDataParams(
            firstName: event.firstName,
            lastName: event.lastName,
            location: event.location,
            lattitude: event.lattitude,
            longitude: event.longitude,
            bussinessName: event.businessName,
            accountType: event.accountType,
            community: event.community,
            officialEmail: event.officialEmail,
            officialPhone: event.officialPhone,
            ownerIdNumber: event.ownerIdNumber,
            ownerIdFullName: event.ownerIdFullName,
            statePosition: event.statePosition,
            isOwner: event.isOwner,
            admitNotOwner: event.admitNotOwner,
            accountOwnerPhone: event.accountOwnerPhone,
            accountID: event.accountID,
            callType: event.callType,
            address: event.address));

    await result.fold((failure) async {
      emit(SaveVendorProfileDataFailure(error: _mapFailureToMessage(failure)));
    }, (response) async {
      if (response.status == false) {
        emit(SaveVendorProfileDataFailure(error: response.message ?? ""));
      } else {
        emit(SaveVendorProfileDataSuccess(profileTextDataResponse: response));
        Map<String, String> protocolJson = _createUploadProtocolJson(
            protocolId: response.data?.vendId ?? "",
            protocolTime: event.protocolTime,
            protocolType: event.protocolType);

        Map<String, String> fileExpiryJson = _createFileExpiryDataJson(
          proofExpiryDate: event.proofExpiryDate,
          taxExpiryDate: event.taxExpiryDate,
          tradeExpiryDate: event.tradeExpiryDate,
          authPersonExpiryDate: event.authPersonExpiryDate,
          empExpiryDate: event.empExpiryDate,
          passportExpiryDate: event.passportExpiryDate,
        );

        await _saveVendorProfileImagesData(emit, protocolJson, fileExpiryJson,
            event.accountFiles, event.profileFiles);
      }
    });
  }

  ///==================== SAVE VENDOR PROFILE FILE DATA

  Future<void> _saveVendorProfileImagesData(
    Emitter<UserProfileState> emit,
    Map<String, String> protocolJson,
    Map<String, String> fileExpiryJson,
    List<PlatformFile> accountFiles,
    List<PlatformFile> profileFiles,
  ) async {
    emit(SaveVendorProfileImageDataLoading());

    var accountZipBytes = await compressFilesToZIP(accountFiles, emit);
    var profileZipBytes = await compressFilesToZIP(profileFiles, emit);
    final result = await _userProfileFileDataUseCase(UserProfileFIleDataParams(
        protocolJson: protocolJson,
        fileExpiryJson: fileExpiryJson,
        accountZipBytes: accountZipBytes,
        profileZipBytes: profileZipBytes));

    await result.fold((failure) async {
      emit(SaveVendorProfileImageDataFailure(
          error: _mapFailureToMessage(failure)));
    }, (response) async {
      if (response.status == false) {
        emit(SaveVendorProfileImageDataFailure(error: response.message ?? ""));
      } else {
        emit(SaveVendorProfileImageDataSuccess(
            profileFileDataResponse: response));
      }
    });
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is MachineFailure) {
      return failure.message;
    } else {
      return 'Unexpected error occurred';
    }
  }

  Future<Uint8List> compressFilesToZIP(
      List<PlatformFile> files, Emitter<UserProfileState> emit,
      {String? password}) async {
    emit(SaveVendorProfileImageDataLoading());

    try {
      var encoder = ZipEncoder();
      var archive = Archive();

      for (var file in files) {
        ArchiveFile archiveFile =
            ArchiveFile(file.name, file.bytes!.length, file.bytes!);
        archive.addFile(archiveFile);
      }

      // Correct: No OutputStream and correct compression level
      List<int> zipData = encoder.encode(archive, level: 9);

      return Uint8List.fromList(zipData);
    } catch (e) {
      emit(SaveVendorProfileImageDataFailure(error: e.toString()));
      rethrow;
    }
  }

  Map<String, String> _createUploadProtocolJson(
      {String? protocolId, String? protocolType, DateTime? protocolTime}) {
    final protocol = {
      "id": protocolId ?? "",
      "type": protocolType ?? "",
      "time": protocolTime?.toIso8601String() ?? "",
    };

    return {
      'upload_protocol': jsonEncode(protocol), // Return JSON-encoded protocol
    };
  }

  /// ===================   CREATE FILE EXPIRY FOR VENDOR

  Map<String, String> _createFileExpiryDataJson({
    String? proofExpiryDate,
    String? taxExpiryDate,
    String? tradeExpiryDate,
    String? authPersonExpiryDate,
    String? empExpiryDate,
    String? passportExpiryDate,
  }) {
    String formatDateTime(String? dateStr) {
      if (dateStr == null || dateStr.isEmpty) return "";
      try {
        DateTime date = DateTime.parse(dateStr);
        return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
      } catch (e) {
        return dateStr; // fallback to original if parse fails
      }
    }

    final fileExpiryData = {
      "proof_expiry_date": formatDateTime(proofExpiryDate ?? ""),
      "tax_expiry_date": formatDateTime(taxExpiryDate ?? ""),
      "trade_expiry_date": formatDateTime(tradeExpiryDate ?? ""),
      "auth_person_expiry_date": formatDateTime(authPersonExpiryDate ?? ""),
      "em_expiry_date": formatDateTime(empExpiryDate ?? ""),
      "passport_expiry_date": formatDateTime(passportExpiryDate ?? ""),
    };

    return {"file_expiry_data": jsonEncode(fileExpiryData)};
  }

  ////  ==============  SAVE GARAGE PROFILE DATA =================================================================================

  Future<void> _saveGarageProfileData(
      SaveGarageProfileDataEvent event, Emitter<UserProfileState> emit) async {
    emit(SaveGarageProfileTextDataLoading());

    final result = await _garageProfileTextDataUseCase(
        GarageProfileTextDataParams(
            accId: event.accId,
            firstName: event.firstName,
            lastName: event.lastName,
            email: event.email,
            phone: event.phone,
            garageEmail: event.garageEmail,
            businessPhone: event.businessPhone,
            garageName: event.garageName,
            accountType: event.accountType,
            location: event.location,
            long: event.long,
            lat: event.lat,
            garageLocation: event.garageLocation,
            country: event.country,
            address: event.address,
            iAgreeToTerms: event.iAgreeToTerms,
            callType: event.callType));

    await result.fold(
      (failure) async {
        emit(SaveGarageProfileTextDataFailure(
            error: _mapFailureToMessage(failure)));
      },
      (res) async {
        if (res.status == false) {
          emit(SaveGarageProfileTextDataFailure(
            error: res.message,
          ));
        } else {
          emit(SaveGarageProfileTextDataSuccess(garageProfileEntity: res));

          Map<String, String> protocolJson = _createUploadProtocolJson(
              protocolId: res.graId,
              protocolTime: event.protocolTime,
              protocolType: event.protocolType);

          Map<String, String> fileExpiryJson = _createFileExpiryGARAGEDataJson(
              registrationCertificateExpiryData:
                  event.registrationCertificateExpiry,
              proofOfLocExpiry: event.proofOfLocationExpiry);

          await _saveGARAGEProfileImagesData(emit, protocolJson, fileExpiryJson,
              event.accountFiles, event.profileFiles);
        }
      },
    );
  }

  /// ===================   CREATE FILE EXPIRY FOR GARAGE

  Map<String, String> _createFileExpiryGARAGEDataJson({
    String? registrationCertificateExpiryData,
    String? proofOfLocExpiry,
  }) {
    String formatDateTime(String? dateStr) {
      if (dateStr == null || dateStr.isEmpty) return "";
      try {
        DateTime date = DateTime.parse(dateStr);
        return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
      } catch (e) {
        return dateStr; // fallback to original if parse fails
      }
    }

    final fileExpiryData = {
      "registration_certificate_expiry_data":
          formatDateTime(registrationCertificateExpiryData),
      "proof_of_location_expiry_data": formatDateTime(proofOfLocExpiry)
    };
    return {"file_expiry_data": jsonEncode(fileExpiryData)};
  }

  // ====================  SAVE GARAGE IMAGES

  Future<void> _saveGARAGEProfileImagesData(
    Emitter<UserProfileState> emit,
    Map<String, String> protocolJson,
    Map<String, String> fileExpiryJson,
    List<PlatformFile> accountFiles,
    List<PlatformFile> profileFiles,
  ) async {
    emit(SaveGarageImageDataLoading());

    var accountZipBytes = await compressFilesToZIPGARAge(accountFiles, emit);
    var profileZipBytes = await compressFilesToZIPGARAge(profileFiles, emit);
    final result = await _garageProfileFileDataUseCase(
        GarageProfileFIleDataParams(
            protocolJson: protocolJson,
            fileExpiryJson: fileExpiryJson,
            accountZipBytes: accountZipBytes,
            profileZipBytes: profileZipBytes));

    await result.fold((failure) async {
      emit(SaveGarageImageDataFailure(error: _mapFailureToMessage(failure)));
    }, (response) async {
      if (response.status == false) {
        emit(SaveGarageImageDataFailure(error: response.message));
      } else {
        emit(SaveGarageImageDataSuccess(
            garageProfileUploadFileDataEntity: response));
      }
    });
  }

  Future<Uint8List> compressFilesToZIPGARAge(
      List<PlatformFile> files, Emitter<UserProfileState> emit,
      {String? password}) async {
    emit(SaveGarageImageDataLoading());

    try {
      var encoder = ZipEncoder();
      var archive = Archive();

      for (var file in files) {
        ArchiveFile archiveFile =
            ArchiveFile(file.name, file.bytes!.length, file.bytes!);
        archive.addFile(archiveFile);
      }

      // ✅ No OutputStream, use level: 9 directly
      List<int> zipData = encoder.encode(archive, level: 9);

      return Uint8List.fromList(zipData);
    } catch (e) {
      emit(SaveGarageImageDataFailure(error: e.toString()));
      rethrow;
    }
  }

  // ====================  GET GARAGE PROFILES

  FutureOr<void> _getGaraProfile(
      GetGarageProfileEvent event, Emitter<UserProfileState> emit) async {
    emit(GetGarageProfilesLoading());

    final result = await _garageProfilesUseCase(GarageProfilesParams(
        accountId: event.accountId, garageId: event.garageId));

    result.fold(
      (failure) {
        emit(GetGarageProfilesFailure(error: _mapFailureToMessage(failure)));
      },
      (res) async {
        if (res.status == false) {
          emit(GetGarageProfilesFailure(error: res.message));
        } else {
          emit(GetGarageProfilesSuccess(garageProfilesEntity: res));
          SessionController().setActiveUserInfo(
            name: res.garages.first.garageName,
          );
        }
      },
    );
  }

////////////////. NORMAL USER PROFILE SECTION======================================================

  Future<void> _updateNormalUserProfile(
    UpdateNormalUserProfileEvent event,
    Emitter<UserProfileState> emit,
  ) async {
    emit(UpdateNormalUserProfileLoading());

    final result = await _normalUserProfileUseCase(
      UpdateNormalUserProfileParams(
          accId: event.accId,
          firstName: event.firstName,
          lastName: event.lastName,
          phone: event.phone,
          email: event.email),
    );

    await result.fold(
      (failure) async {
        emit(UpdateNormalUserProfileFailure(
            error: _mapFailureToMessage(failure)));
      },
      (res) async {
        // ✅ Step 1: Emit success for profile update
        emit(const UpdateNormalUserProfileSuccess(
          message: "Profile updated successfully",
        ));

        // ✅ Step 2: Create protocolJson & fileExpiryJson using helper methods
        final protocolJson = _createUploadProtocolJson(
          protocolId: event.accId,
          protocolTime: event.protocolTime,
          protocolType: event.protocolType,
        );

        final fileExpiryJson = _createFileExpiryGARAGEDataJson(
          registrationCertificateExpiryData:
              event.registrationCertificateExpiry,
          proofOfLocExpiry: event.proofOfLocationExpiry,
        );

        // ✅ Step 3: Call the upload image function
        await _updateNormalUserProfileImagesData(
          event.userProfileImage,
          protocolJson,
          fileExpiryJson,
          emit,
        );
      },
    );
  }

  //============ ADD NORMAL USER PROFILE IMAGE DATA

  Future<void> _updateNormalUserProfileImagesData(
    final PlatformFile? userProfileImage,
    final Map<String, String> protocolJson,
    final Map<String, String> fileExpiryJson,
    Emitter<UserProfileState> emit,
  ) async {
    emit(SaveNormalUserImageDataLoading());

    try {
      var accountZipBytes = await compressSingleFileToZIP(userProfileImage);

      final result =
          await _normalProfileImageUseCase(NormalProfileFIleDataParams(
        protocolJson: protocolJson,
        fileExpiryJson: fileExpiryJson,
        accountZipBytes: accountZipBytes,
      ));

      await result.fold(
        (failure) async {
          emit(SaveNormalUserImageDataFailure(
            error: _mapFailureToMessage(failure),
          ));
        },
        (response) async {
          if (response.status == false) {
            emit(SaveNormalUserImageDataFailure(error: response.message));
          } else {
            // ✅ Extract uploaded profile image URL
            final accountFilesMap = response.uploadedFilesState.account.files;

            MapEntry<String, FileEntity>? profileEntry;
            for (final entry in accountFilesMap.entries) {
              if (entry.key.startsWith('${FileNameConvention.profile}_')) {
                profileEntry = entry;
                break;
              }
            }

            final profileUrl = profileEntry?.value.url;

            if (profileUrl != null && profileUrl.isNotEmpty) {
              // ✅ Save to Hive
              await MainBoxMixin().addData(
                MainBoxKeys.normalUserProfileImage,
                profileUrl,
              );

              // ✅ Update notifier so UI listens
              SessionController().setNormalUserData(
                profileImage: profileUrl,
                firstName: "",
                lastName: "",
                email: "",
                phone: "",
              );
            } else {
              await MainBoxMixin().addData(
                MainBoxKeys.normalUserProfileImage,
                MainBoxMixin.mainBox
                        ?.get(MainBoxKeys.normalUserProfileImage.name) ??
                    "",
              );

              // ✅ Update notifier so UI listens
              SessionController().setNormalUserData(
                profileImage: MainBoxMixin.mainBox
                        ?.get(MainBoxKeys.normalUserProfileImage.name) ??
                    "",
                firstName: "",
                lastName: "",
                email: "",
                phone: "",
              );
            }

            // ✅ Emit final success state
            emit(SaveNormalUserImageDataSuccess(
              normalUserProfileImageData: response,
            ));
          }
        },
      );
    } catch (e) {
      emit(SaveNormalUserImageDataFailure(error: e.toString()));
    }
  }

  ///.  Compress Single ZIP FIle
  ///
  Future<Uint8List> compressSingleFileToZIP(
    PlatformFile? file, {
    String? password,
  }) async {
    try {
      final encoder = ZipEncoder();
      final archive = Archive();

      final archiveFile = ArchiveFile(file?.name ?? "",
          file?.bytes?.length ?? 0, file?.bytes ?? Uint8List(0));
      archive.addFile(archiveFile);

      final List<int> zipData = encoder.encode(archive, level: 9);
      return Uint8List.fromList(zipData);
    } catch (e) {
      // If you still want to catch and rethrow, no emit here
      throw Exception("ZIP compression failed: $e");
    }
  }
}
