import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/all_parts_enitity.dart';

class AllPArtsModel extends AllPartsEntity {
  const AllPArtsModel({
    required int currentPage,
    required List<PartDataModel> data,
    required String firstPageUrl,
    required int from,
    required int lastPage,
    required String lastPageUrl,
    required List<LinkModel> links,
    required String nextPageUrl,
    required String path,
    required int perPage,
    required String prevPageUrl,
    required int to,
    required int total,
  }) : super(
          currentPage: currentPage,
          data: data,
          firstPageUrl: firstPageUrl,
          from: from,
          lastPage: lastPage,
          lastPageUrl: lastPageUrl,
          links: links,
          nextPageUrl: nextPageUrl,
          path: path,
          perPage: perPage,
          prevPageUrl: prevPageUrl,
          to: to,
          total: total,
        );

  factory AllPArtsModel.fromJson(Map<String, dynamic> json) {
    return AllPArtsModel(
      currentPage: json['current_page'] ?? 0,
      data: (json['data'] as List? ?? [])
          .map((e) => PartDataModel.fromJson(e))
          .toList(),
      firstPageUrl: json['first_page_url'] ?? '',
      from: json['from'] ?? 0,
      lastPage: json['last_page'] ?? 0,
      lastPageUrl: json['last_page_url'] ?? '',
      links: (json['links'] as List? ?? [])
          .map((e) => LinkModel.fromJson(e))
          .toList(),
      nextPageUrl: json['next_page_url'] ?? '',
      path: json['path'] ?? '',
      perPage: json['per_page'] ?? 0,
      prevPageUrl: json['prev_page_url'] ?? '',
      to: json['to'] ?? 0,
      total: json['total'] ?? 0,
    );
  }
}

// The rest of the model classes will be added in the next block due to length.

class PartDataModel extends PartDataEntity {
  const PartDataModel({
    required int id,
    required String inveId,
    required String partId,
    required String subVenId,
    required String vendId,
    required String makeId,
    required String modelId,
    required String catId,
    required String subCatId,
    required String stockId,
    required String quantity,
    required String year,
    required String salePrice,
    required String retailPrice,
    required String description,
    required InventoryModel inventory,
    required VendorModel vendor,
    required List<PartImageModel> image,
    required PartCategoryModel partCategory,
    required PartNameModel partName,
  }) : super(
          id: id,
          inveId: inveId,
          partId: partId,
          subVenId: subVenId,
          vendId: vendId,
          makeId: makeId,
          modelId: modelId,
          catId: catId,
          subCatId: subCatId,
          stockId: stockId,
          quantity: quantity,
          year: year,
          salePrice: salePrice,
          retailPrice: retailPrice,
          description: description,
          inventory: inventory,
          vendor: vendor,
          image: image,
          partCategory: partCategory,
          partName: partName,
        );

  factory PartDataModel.fromJson(Map<String, dynamic> json) {
    return PartDataModel(
      id: json['id'] ?? 0,
      inveId: json['inve_id'] ?? '',
      partId: json['part_id'] ?? '',
      subVenId: json['sub_ven_id'] ?? '',
      vendId: json['vend_id'] ?? '',
      makeId: json['make_id'] ?? '',
      modelId: json['model_id'] ?? '',
      catId: json['cat_id'] ?? '',
      subCatId: json['sub_cat_id'] ?? '',
      stockId: json['stock_id'] ?? '',
      quantity: json['quantity'] ?? '',
      year: json['year'] ?? '',
      salePrice: json['sale_price'] ?? '',
      retailPrice: json['retail_price'] ?? '',
      description: json['description'] ?? '',
      inventory: InventoryModel.fromJson(json['inventory'] ?? {}),
      vendor: VendorModel.fromJson(json['vendor'] ?? {}),
      image: (json['image'] as List? ?? [])
          .map((e) => PartImageModel.fromJson(e))
          .toList(),
      partCategory: PartCategoryModel.fromJson(json['part_category'] ?? {}),
      partName: PartNameModel.fromJson(json['part_name'] ?? {}),
    );
  }
}

class InventoryModel extends InventoryEntity {
  const InventoryModel({
    required int id,
    required String inveId,
    required String vendId,
    required String inveClass,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          inveId: inveId,
          vendId: vendId,
          inveClass: inveClass,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory InventoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryModel(
      id: json['id'] ?? 0,
      inveId: json['inve_id'] ?? '',
      vendId: json['vend_id'] ?? '',
      inveClass: json['inve_class'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class VendorModel extends VendorEntity {
  const VendorModel({
    required int id,
    required String accId,
    required String vendId,
    required String address,
    required String businessName,
    required String location,
    required String long,
    required String lat,
    required String country,
    required String officialEmail,
    required String officialPhone,
    required bool isOwner,
    required bool iAdmitNotOwner,
    required int main,
    required int totalListing,
    required String createdAt,
    required String updatedAt,
    String? ownerIdNumber,
    String? ownerIdFullName,
    String? tradeLicenseNumber,
    String? profileDocStateArrayId,
    String? statePosition,
    String? profileStateLable,
    String? stateId,
    int? totalListingConver,
    String? listingPerformance,
    int? totalImperssions,
    int? totalClikcs,
    int? totalBranches,
    int? totalListingRequested,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          address: address,
          businessName: businessName,
          location: location,
          long: long,
          lat: lat,
          country: country,
          officialEmail: officialEmail,
          officialPhone: officialPhone,
          isOwner: isOwner,
          iAdmitNotOwner: iAdmitNotOwner,
          main: main,
          totalListing: totalListing,
          createdAt: createdAt,
          updatedAt: updatedAt,
          ownerIdNumber: ownerIdNumber,
          ownerIdFullName: ownerIdFullName,
          tradeLicenseNumber: tradeLicenseNumber,
          profileDocStateArrayId: profileDocStateArrayId,
          statePosition: statePosition,
          profileStateLable: profileStateLable,
          stateId: stateId,
          totalListingConver: totalListingConver,
          listingPerformance: listingPerformance,
          totalImperssions: totalImperssions,
          totalClikcs: totalClikcs,
          totalBranches: totalBranches,
          totalListingRequested: totalListingRequested,
        );

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'] ?? 0,
      accId: json['acc_id'] ?? '',
      vendId: json['vend_id'] ?? '',
      address: json['address'] ?? '',
      businessName: json['business_name'] ?? '',
      location: json['location'] ?? '',
      long: json['long'] ?? '',
      lat: json['lat'] ?? '',
      country: json['country'] ?? '',
      officialEmail: json['official_email'] ?? '',
      officialPhone: json['official_phone'] ?? '',
      isOwner: json['isOwner'] == 1,
      iAdmitNotOwner: json['i_admit_not_owner'] == 1,
      main: json['main'] ?? 0,
      totalListing: json['totalListing'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      ownerIdNumber: json['owner_id_number'] ?? '',
      ownerIdFullName: json['owner_id_full_name'] ?? '',
      tradeLicenseNumber: json['trade_license_number'] ?? '',
      profileDocStateArrayId: json['profile_doc_state_array_id'] ?? '',
      statePosition: json['state_position'] ?? '',
      profileStateLable: json['profile_state_lable'] ?? '',
      stateId: json['state_id'] ?? '',
      totalListingConver: json['total_listing_conver'] ?? 0,
      listingPerformance: json['listing_performance'] ?? '',
      totalImperssions: json['total_imperssions'] ?? 0,
      totalClikcs: json['total_clikcs'] ?? 0,
      totalBranches: json['total_branches'] ?? 0,
      totalListingRequested: json['TotalListingRequested'] ?? 0,
    );
  }
}

class PartImageModel extends PartImageEntity {
  const PartImageModel({
    required int id,
    required String partId,
    required String fileId,
    required String description,
    required String fileName,
    required String filePath,
    required int fileSize,
    required String mediaType,
    required bool uploaded,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          partId: partId,
          fileId: fileId,
          description: description,
          fileName: fileName,
          filePath: filePath,
          fileSize: fileSize,
          mediaType: mediaType,
          uploaded: uploaded,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartImageModel.fromJson(Map<String, dynamic> json) {
    return PartImageModel(
      id: json['id'] ?? 0,
      partId: json['part_id'] ?? '',
      fileId: json['file_id'] ?? '',
      description: json['description'] ?? '',
      fileName: json['file_name'] ?? '',
      filePath: json['file_path'] ?? '',
      fileSize: json['file_size'] ?? 0,
      mediaType: json['media_type'] ?? '',
      uploaded: json['uploaded'] == 1,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class PartCategoryModel extends PartCategoryEntity {
  const PartCategoryModel({
    required int id,
    required String catId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          catId: catId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartCategoryModel.fromJson(Map<String, dynamic> json) {
    return PartCategoryModel(
      id: json['id'] ?? 0,
      catId: json['cat_id'] ?? '',
      name: json['name'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class PartNameModel extends PartNameEntity {
  const PartNameModel({
    required int id,
    required String catId,
    required String partNameId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          catId: catId,
          partNameId: partNameId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartNameModel.fromJson(Map<String, dynamic> json) {
    return PartNameModel(
      id: json['id'] ?? 0,
      catId: json['cat_id'] ?? '',
      partNameId: json['part_name_id'] ?? '',
      name: json['name'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}

class LinkModel extends LinkEntity {
  const LinkModel({
    required String url,
    required String label,
    required bool active,
  }) : super(
          url: url,
          label: label,
          active: active,
        );

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    return LinkModel(
      url: json['url'] ?? '',
      label: json['label'] ?? '',
      active: json['active'] ?? false,
    );
  }
}
