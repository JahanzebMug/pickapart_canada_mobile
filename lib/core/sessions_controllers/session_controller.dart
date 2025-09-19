import 'package:flutter/material.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';

class SessionController {
  static final SessionController _sessionController =
      SessionController._internal();

  factory SessionController() {
    return _sessionController;
  }

  SessionController._internal();

  // ====== regitration name and email for showing on otp page
  String registrationEmail = "";
  String registrationName = "";

  // ================= TEMP ID FOR SETTING PARTS IMPRESSION

  // IDS FOR SETTING PART IMAPRESSION
  String accIDD = "";
  String vendorIdd = "";
  String partIdd = "";
  String vendorAccIdc = "";

  ///  INDEX FOR CHANGING PAGES FROM TOP BAR

  ValueNotifier<int> selectedPageIndex = ValueNotifier<int>(0);

  // ============= VALUES FOR HOME PAGE FILTERS LIKE CATEGORISE, YEAR , MAKE, MODEL, PART,SUBPART,LOCATION,COMMUNITY

  String selectedYear = "";
  String make = "";
  String makeId = "";
  String model = "";
  String modelId = "";
  String selectedPart = "";
  String selectedPartID = "";
  String selectedSubart = "";
  String selectedSubartID = "";
  String selectedLocation = "";
  String selectedComminity = "";
  String selectedStatus = "";
  String selectedSortBy = "";
  String selectedDistance = "";
  String selectedCategory = "";
  String selectedCategoryId = "";
  String vinNumberBarcode = "";

  String totalPartsComing = "";
  //  ================== USER PROFIE RELATED ALL DATA   -----------

  String selectedBussinessType = "";

  String bussinessName = "";
  double lat = 0.0;
  double lang = 0.0;
  String activeSideBarState = "";
  String selectedGarageIdFOrNewProfile = "";
  GarageEntity? firstGarageProfile;
  AccountEntity? accountProfile;
  String garageId = "";
  String profileApiCalltype = "";

  final ValueNotifier<String> garageNameNotifier = ValueNotifier<String>('');
  final ValueNotifier<String> garageActiveProfileImageNotifier =
      ValueNotifier<String>('');

  String get garageName => garageNameNotifier.value;
  String get activeGarageImage => garageActiveProfileImageNotifier.value;

  // ============= NORMAL USER PROFILE DATA

  final ValueNotifier<String> normalUserProfileImageNotifier =
      ValueNotifier<String>('');
  String get normalUserProfileImage => normalUserProfileImageNotifier.value;

  String firsName = "";

  String lastName = "";
  String userEmail = "";
  String userPhone = "";

  void setNormalUserData({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? profileImage,
  }) {
    firsName = firstName ?? "";
    lastName = lastName ?? "";
    userEmail = email ?? "";
    userPhone = phone ?? "";
    normalUserProfileImageNotifier.value = profileImage ?? "";

    debugPrint(
        "Normal User Profile Updated: $firsName $lastName, $userEmail, $userPhone,$normalUserProfileImage");
  }

  void setActiveUserInfo({String? name, String? image}) {
    garageNameNotifier.value = name ?? "";
    garageActiveProfileImageNotifier.value = image ?? "";
    debugPrint("Garage name updated: ${garageNameNotifier.value}");
    debugPrint(
        "Garage image updated: ${garageActiveProfileImageNotifier.value}");
  }
  // ======================  RESET PASSWARD RELATED DATA

  String email = "";
  String accountId = "";
  String otpId = "";

  // =========== FOR PART UPDAT

  List<int> selectedYearsList = [];

  //========== SAVING GARAGE NOTIFICATION
  List<NotificationEntity> notifications = [];
}

enum ActiveScreenSection {
  main,
  selectYears,
  selectParts,
  selectLocations,
}
