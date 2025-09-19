// ignore_for_file: constant_identifier_names

class ListAPI {
  ListAPI._();
  static const String ApiBaseUrl =
      'https://api-authentication-service.pick-a-part.ca/';

  static const String ApiBaseUrlVendor =
      'https://api-vendor-service.pick-a-part.ca/api/';
  static const String ApiBaseUrlPart =
      'https://api-parts-service.pick-a-part.ca/api/';

  static const String vendorFileManagmentBaseUrl =
      'https://api-files-magangment-service.pick-a-part.ca/api/';

  static const String ApiBaseUrlGarage =
      'https://api-garage-service.pick-a-part.ca/api/';

  static const String registerUser = '${ApiBaseUrl}registration';
  static const String generateOtp = '${ApiBaseUrl}generate-otp';
  static const String verifyOtp = '${ApiBaseUrl}verify-otp';
  static const String resetPassward = '${ApiBaseUrl}restPassword';
  static const String loginUser = '${ApiBaseUrl}login';
  static const String uploadVendorTextualInfo =
      '${ApiBaseUrlVendor}update-profile-by-id';

  static const String updateFcm = '${ApiBaseUrl}update-fcm-token';

  static const String createProfileById =
      '${ApiBaseUrlVendor}create-profile-by-id';

  static const String updateVendorProfile =
      '${ApiBaseUrlVendor}update-profile-by-id';
  static const String uploadImagesOrDocByID =
      '${ApiBaseUrlVendor}upload-imagesOrDoc-by-id';
  static const String getVehicleMakeModel = '${ApiBaseUrlVendor}getCategory';

  static const String getVendorInventorys =
      '${ApiBaseUrlVendor}getVendorInventory';

  static const String inventoryType = '${ApiBaseUrlVendor}inventory-types';
  static const String getSearchResults = '${ApiBaseUrlPart}filter-parts';
  static const String setPartImpression =
      '${ApiBaseUrlPart}set-part-impression';

  // ========== GARAGE
  static const String createGarageProfileById =
      '${ApiBaseUrlGarage}create-profile-by-id';

  static const String updateGarageProfileById =
      '${ApiBaseUrlGarage}update-profile-by-id';
  static const String updateNormalUser = '${ApiBaseUrl}updateAccount';

  static const String garageProfiles = '${ApiBaseUrlGarage}garage-profiles';

  static const String sendPartRequest = '${ApiBaseUrlGarage}create-request';

  //  vendor
  static const String addParts = '${ApiBaseUrlVendor}addPart';

  static const String addPartsImages =
      '${vendorFileManagmentBaseUrl}uploadPartsImage';
  static const String getPartsCategory = '${ApiBaseUrlVendor}getPartsCategory';

  static const String getVendorProfiles =
      '${ApiBaseUrlVendor}get-vendor-profiles';
  static const String updatePart = '${ApiBaseUrlVendor}updatePart';

  static const String getProfileById = '${ApiBaseUrlVendor}get-profile-by-id';

  static const String getPArtListingChannelAccess =
      "https://api-vendor-service-live.ae/api/live-stream";

  static const String getAllParts =
      'https://api-vendor-service-live.pick-a-part.ca/public/api/vendor/dashboard/update/747310';

  static const String fetchAllOverViewParts =
      'https://api-vendor-service-live.pick-a-part.ca/api/overview';
  static const String fetchAllPartlistingParts =
      'https://api-vendor-service-live.pick-a-part.ca/api/partlisting';
}
