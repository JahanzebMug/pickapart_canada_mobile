import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';

import '../../features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

class VendorSessionController {
  static final VendorSessionController _sessionController =
      VendorSessionController._internal();

  factory VendorSessionController() {
    return _sessionController;
  }

  VendorSessionController._internal();
  VnedorAllPartsEntity? vendorAllvartsEntity;
  String selectedCategory = "";

  String selectedCategoryId = "";
  List<int> selectedYear = [];
  String make = "";
  String makeId = "";
  String model = "";
  String modelId = "";
  List<PlatformFile> partsimages = [];
  String selectedPart = "";
  String selectedPartID = "";
  String selectedSubPart = "";
  String selectedSubartID = "";
  String wholeSalePrice = "";
  String retialPrice = "";
  String quantity = "";
  PlatformFile? selectedQARPdf;
  String defaultDescription = "";

  // ================  FOR VENDOR ACCOUNT
  String vandorId = "";

  // FOR UPDATING PART SAVE PART ENTITY
  PartEntity? partData;

  String totalVendorAccount = "";
  final ValueNotifier<String> vendorNameNotifier = ValueNotifier<String>('');
  final ValueNotifier<String> vendorActiveProfileImageNotifier =
      ValueNotifier<String>('');
  String get vendorName => vendorNameNotifier.value;
  String get activeVendorImage => vendorActiveProfileImageNotifier.value;

  void setActiveUserInfo({String? name, String? image}) {
    vendorNameNotifier.value = name ?? "";
    vendorActiveProfileImageNotifier.value = image ?? "";
    debugPrint("Garage name updated: ${vendorNameNotifier.value}");
    debugPrint(
        "Garage image updated: ${vendorActiveProfileImageNotifier.value}");
  }

  String vendorSideBarSelectedItem = "";
  VendorProfileEntity? vendorProfile;

// ============= SAVING NOTIFICATION OF VENDOR

  /// Reset all session-scoped state (use on logout / account switch)
  void reset() {
    // Filters / selections
    selectedCategory = "";
    selectedCategoryId = "";
    selectedYear = [];
    make = "";
    makeId = "";
    model = "";
    modelId = "";
    selectedPart = "";
    selectedPartID = "";
    selectedSubPart = "";
    selectedSubartID = "";
    wholeSalePrice = "";
    retialPrice = "";
    quantity = "";
    defaultDescription = "";

    // Files
    partsimages = [];
    selectedQARPdf = null;

    // Vendor account
    vandorId = "";
    vendorSideBarSelectedItem = "";
    vendorProfile = null;
    totalVendorAccount = "";

    // Part being edited / previewed
    partData = null;

    // Notifiers (emit fresh values so listeners update UI)
    vendorNameNotifier.value = '';
    vendorActiveProfileImageNotifier.value = '';

    // Optional: log for debugging
    debugPrint("✅ VendorSessionController.reset(): session cleared.");
  }
}
