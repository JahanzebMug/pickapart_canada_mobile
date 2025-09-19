// overview_all_parts_model.dart

import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

class VendorAllPartsModel extends VnedorAllPartsEntity {
  const VendorAllPartsModel({
    required int currentPage,
    required List<PartModel> data,
    required String firstPageUrl,
    required int from,
    required int lastPage,
    required String lastPageUrl,
    required List<LinkModel> links,
    required String? nextPageUrl, // nullable
    required String path,
    required int perPage,
    required String? prevPageUrl, // nullable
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

  factory VendorAllPartsModel.fromJson(Map<String, dynamic> json) {
    // API wraps pagination under json['data']; fall back to root if already unwrapped
    final Map<String, dynamic> src = (json['data'] is Map<String, dynamic>)
        ? (json['data'] as Map<String, dynamic>)
        : json;

    int asInt(dynamic v) {
      if (v is int) return v;
      if (v is String) return int.tryParse(v) ?? 0;
      return 0;
    }

    List<PartModel> parts() {
      final raw = src['data'];
      if (raw is List) {
        return raw
            .map((e) => PartModel.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
      }
      return const <PartModel>[];
    }

    List<LinkModel> links() {
      final raw = src['links'];
      if (raw is List) {
        return raw
            .map((e) => LinkModel.fromJson((e as Map).cast<String, dynamic>()))
            .toList();
      }
      return const <LinkModel>[];
    }

    return VendorAllPartsModel(
      currentPage: asInt(src['current_page']),
      data: parts(),
      firstPageUrl: (src['first_page_url'] ?? '').toString(),
      from: asInt(src['from']),
      lastPage: asInt(src['last_page']),
      lastPageUrl: (src['last_page_url'] ?? '').toString(),
      links: links(),
      nextPageUrl: (src['next_page_url'] == null)
          ? null
          : src['next_page_url'].toString(),
      path: (src['path'] ?? '').toString(),
      perPage: asInt(src['per_page']),
      prevPageUrl: (src['prev_page_url'] == null)
          ? null
          : src['prev_page_url'].toString(),
      to: asInt(src['to']),
      total: asInt(src['total']),
    );
  }

  Map<String, dynamic> toJson() => {
        'current_page': currentPage,
        'data': (data as List<PartModel>).map((e) => e.toJson()).toList(),
        'first_page_url': firstPageUrl,
        'from': from,
        'last_page': lastPage,
        'last_page_url': lastPageUrl,
        'links': (links as List<LinkModel>).map((e) => e.toJson()).toList(),
        'next_page_url': nextPageUrl, // nullable
        'path': path,
        'per_page': perPage,
        'prev_page_url': prevPageUrl, // nullable
        'to': to,
        'total': total,
      };
}

class PartModel extends PartEntity {
  const PartModel({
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
    required List<NotificationModelData> notifications,
    required List<AccountNotificationModelData> accountnotifications,
    required List<ImpressionModelData> impression,
    required PartNameModel partName,
    required String createdAt,
    required String updatedAt,
    PartsMakeModel? make,
    PartsModelData? partsModel,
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
          createdAt: createdAt,
          updatedAt: updatedAt,
          notifications: notifications,
          impression: impression,
          accountnotifications: accountnotifications,
          make: make,
          partsModel: partsModel,
        );

  factory PartModel.fromJson(Map<String, dynamic> json) {
    return PartModel(
      id: json['id'] ?? 0,
      inveId: (json['inve_id'] ?? '').toString(),
      partId: (json['part_id'] ?? '').toString(),
      subVenId: (json['sub_ven_id'] ?? '').toString(),
      vendId: (json['vend_id'] ?? '').toString(),
      makeId: (json['make_id'] ?? '').toString(),
      modelId: (json['model_id'] ?? '').toString(),
      catId: (json['cat_id'] ?? '').toString(),
      subCatId: (json['sub_cat_id'] ?? '').toString(),
      stockId: (json['stock_id'] ?? '').toString(),
      quantity: (json['quantity'] ?? '').toString(),
      year: (json['year'] ?? '').toString(),
      salePrice: (json['sale_price'] ?? '').toString(),
      retailPrice: (json['retail_price'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      inventory: InventoryModel.fromJson(json['inventory'] ?? {}),
      vendor: VendorModel.fromJson(json['vendor'] ?? {}),
      image: (json['image'] as List? ?? [])
          .map((e) =>
              PartImageModel.fromJson((e as Map).cast<String, dynamic>()))
          .toList(),
      partCategory: PartCategoryModel.fromJson(json['part_category'] ?? {}),
      partName: PartNameModel.fromJson(json['part_name'] ?? {}),
      createdAt: (json['created_at'] ?? '').toString(),
      updatedAt: (json['updated_at'] ?? '').toString(),
      notifications: (json['notification'] as List? ?? [])
          .map((e) => NotificationModelData.fromJson(
              (e as Map).cast<String, dynamic>()))
          .toList(),
      accountnotifications: (json['account_notification'] as List? ?? [])
          .map((e) => AccountNotificationModelData.fromJson(
              (e as Map).cast<String, dynamic>()))
          .toList(),
      impression: (json['impressions'] as List? ?? [])
          .map((e) =>
              ImpressionModelData.fromJson((e as Map).cast<String, dynamic>()))
          .toList(),
      make: (json['make'] is Map && (json['make'] as Map).isNotEmpty)
          ? PartsMakeModel.fromJson(
              (json['make'] as Map).cast<String, dynamic>())
          : null,
      partsModel: (json['model'] is Map && (json['model'] as Map).isNotEmpty)
          ? PartsModelData.fromJson(
              (json['model'] as Map).cast<String, dynamic>())
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'inve_id': inveId,
        'part_id': partId,
        'sub_ven_id': subVenId,
        'vend_id': vendId,
        'make_id': makeId,
        'model_id': modelId,
        'cat_id': catId,
        'sub_cat_id': subCatId,
        'stock_id': stockId,
        'quantity': quantity,
        'year': year,
        'sale_price': salePrice,
        'retail_price': retailPrice,
        'description': description,
        'inventory': (inventory as InventoryModel).toJson(),
        'vendor': (vendor as VendorModel).toJson(),
        'image':
            (image as List<PartImageModel>).map((e) => e.toJson()).toList(),
        'part_category': (partCategory as PartCategoryModel).toJson(),
        'part_name': (partName as PartNameModel).toJson(),
        'created_at': createdAt,
        'updated_at': updatedAt,
        'notification': (notifications as List<NotificationModelData>)
            .map((e) => e.toJson())
            .toList(),
        'impressions': (impression as List<ImpressionModelData>)
            .map((e) => e.toJson())
            .toList(),
        'account_notification':
            (accountnotifications as List<AccountNotificationModelData>)
                .map((e) => e.toJson())
                .toList(),
        if (make != null) 'make': (make as PartsMakeModel).toJson(),
        if (partsModel != null)
          'model': (partsModel as PartsModelData).toJson(),
      };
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

  factory InventoryModel.fromJson(Map<String, dynamic> json) => InventoryModel(
        id: json['id'] ?? 0,
        inveId: (json['inve_id'] ?? '').toString(),
        vendId: (json['vend_id'] ?? '').toString(),
        inveClass: (json['inve_class'] ?? '').toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'inve_id': inveId,
        'vend_id': vendId,
        'inve_class': inveClass,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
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

  factory VendorModel.fromJson(Map<String, dynamic> json) => VendorModel(
        id: json['id'] ?? 0,
        accId: (json['acc_id'] ?? '').toString(),
        vendId: (json['vend_id'] ?? '').toString(),
        address: (json['address'] ?? '').toString(),
        businessName: (json['business_name'] ?? '').toString(),
        location: (json['location'] ?? '').toString(),
        long: (json['long'] ?? '').toString(),
        lat: (json['lat'] ?? '').toString(),
        country: (json['country'] ?? '').toString(),
        officialEmail: (json['official_email'] ?? '').toString(),
        officialPhone: (json['official_phone'] ?? '').toString(),
        isOwner: (json['isOwner'] == 1),
        iAdmitNotOwner: (json['i_admit_not_owner'] == 1),
        main: json['main'] ?? 0,
        totalListing: json['totalListing'] ?? 0,
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
        ownerIdNumber: (json['owner_id_number'] ?? '').toString(),
        ownerIdFullName: (json['owner_id_full_name'] ?? '').toString(),
        tradeLicenseNumber: (json['trade_license_number'] ?? '').toString(),
        profileDocStateArrayId:
            (json['profile_doc_state_array_id'] ?? '').toString(),
        statePosition: (json['state_position'] ?? '').toString(),
        profileStateLable: (json['profile_state_lable'] ?? '').toString(),
        stateId: (json['state_id'] ?? '').toString(),
        totalListingConver: json['total_listing_conver'] ?? 0,
        listingPerformance: (json['listing_performance'] ?? '').toString(),
        totalImperssions: json['total_imperssions'] ?? 0,
        totalClikcs: json['total_clikcs'] ?? 0,
        totalBranches: json['total_branches'] ?? 0,
        totalListingRequested: json['TotalListingRequested'] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'acc_id': accId,
        'vend_id': vendId,
        'address': address,
        'business_name': businessName,
        'location': location,
        'long': long,
        'lat': lat,
        'country': country,
        'official_email': officialEmail,
        'official_phone': officialPhone,
        'isOwner': isOwner ? 1 : 0,
        'i_admit_not_owner': iAdmitNotOwner ? 1 : 0,
        'main': main,
        'totalListing': totalListing,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'owner_id_number': ownerIdNumber,
        'owner_id_full_name': ownerIdFullName,
        'trade_license_number': tradeLicenseNumber,
        'profile_doc_state_array_id': profileDocStateArrayId,
        'state_position': statePosition,
        'profile_state_lable': profileStateLable,
        'state_id': stateId,
        'total_listing_conver': totalListingConver,
        'listing_performance': listingPerformance,
        'total_imperssions': totalImperssions,
        'total_clikcs': totalClikcs,
        'total_branches': totalBranches,
        'TotalListingRequested': totalListingRequested,
      };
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

  factory PartImageModel.fromJson(Map<String, dynamic> json) => PartImageModel(
        id: json['id'] ?? 0,
        partId: (json['part_id'] ?? '').toString(),
        fileId: (json['file_id'] ?? '').toString(),
        description: (json['description'] ?? '').toString(),
        fileName: (json['file_name'] ?? '').toString(),
        filePath: (json['file_path'] ?? '').toString(),
        fileSize: (json['file_size'] ?? 0) is int
            ? (json['file_size'] ?? 0)
            : int.tryParse((json['file_size'] ?? '0').toString()) ?? 0,
        mediaType: (json['media_type'] ?? '').toString(),
        uploaded: (json['uploaded'] == 1),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'part_id': partId,
        'file_id': fileId,
        'description': description,
        'file_name': fileName,
        'file_path': filePath,
        'file_size': fileSize,
        'media_type': mediaType,
        'uploaded': uploaded ? 1 : 0,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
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

  factory PartCategoryModel.fromJson(Map<String, dynamic> json) =>
      PartCategoryModel(
        id: json['id'] ?? 0,
        catId: (json['cat_id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'cat_id': catId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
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

  factory PartNameModel.fromJson(Map<String, dynamic> json) => PartNameModel(
        id: json['id'] ?? 0,
        catId: (json['cat_id'] ?? '').toString(),
        partNameId: (json['part_name_id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'cat_id': catId,
        'part_name_id': partNameId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class LinkModel extends LinkEntity {
  const LinkModel({
    required String? url, // nullable
    required String label,
    required bool active,
  }) : super(url: url, label: label, active: active);

  factory LinkModel.fromJson(Map<String, dynamic> json) => LinkModel(
        url: (json['url'] == null) ? null : json['url'].toString(),
        label: (json['label'] ?? '').toString(),
        active: json['active'] == true || json['active'] == 1,
      );

  Map<String, dynamic> toJson() => {
        'url': url,
        'label': label,
        'active': active,
      };
}

class NotificationModelData extends NotificationEntity {
  const NotificationModelData({
    required int id,
    required String accId,
    required String vendId,
    required String notifiableId,
    required String type,
    required String data,
    required bool read,
    required String? readAt,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          notifiableId: notifiableId,
          type: type,
          data: data,
          read: read,
          readAt: readAt,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory NotificationModelData.fromJson(Map<String, dynamic> json) =>
      NotificationModelData(
        id: json['id'] ?? 0,
        accId: (json['acc_id'] ?? '').toString(),
        vendId: (json['vend_id'] ?? '').toString(),
        notifiableId: (json['notifiable_id'] ?? '').toString(),
        type: (json['type'] ?? '').toString(),
        data: (json['data'] ?? '').toString(),
        read: json['read'] == true || json['read'] == 1,
        readAt: json['read_at']?.toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'acc_id': accId,
        'vend_id': vendId,
        'notifiable_id': notifiableId,
        'type': type,
        'data': data,
        'read': read,
        'read_at': readAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class AccountNotificationModelData extends AccountNotificationEntity {
  const AccountNotificationModelData({
    required int id,
    required String accId,
    required String vendId,
    required String notifiableId,
    required String type,
    required String data,
    required bool read,
    required String? readAt,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          notifiableId: notifiableId,
          type: type,
          data: data,
          read: read,
          readAt: readAt,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory AccountNotificationModelData.fromJson(Map<String, dynamic> json) =>
      AccountNotificationModelData(
        id: json['id'] ?? 0,
        accId: (json['acc_id'] ?? '').toString(),
        vendId: (json['vend_id'] ?? '').toString(),
        notifiableId: (json['notifiable_id'] ?? '').toString(),
        type: (json['type'] ?? '').toString(),
        data: (json['data'] ?? '').toString(),
        read: json['read'] == true || json['read'] == 1,
        readAt: json['read_at']?.toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'acc_id': accId,
        'vend_id': vendId,
        'notifiable_id': notifiableId,
        'type': type,
        'data': data,
        'read': read,
        'read_at': readAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class ImpressionModelData extends ImpressionEntity {
  const ImpressionModelData({
    required int id,
    required String impressionId,
    required String doerId,
    required String type,
    required int value,
    required String partId,
    required String vendId,
    required String? accId,
    required String createdAt,
    required String updatedAt,
    required String? rating,
    required String? review,
  }) : super(
          id: id,
          impressionId: impressionId,
          doerId: doerId,
          type: type,
          value: value,
          partId: partId,
          vendId: vendId,
          accId: accId,
          createdAt: createdAt,
          updatedAt: updatedAt,
          rating: rating,
          review: review,
        );

  factory ImpressionModelData.fromJson(Map<String, dynamic> json) =>
      ImpressionModelData(
        id: json['id'] ?? 0,
        impressionId: (json['imp_id'] ?? '').toString(),
        doerId: (json['doer_id'] ?? '').toString(),
        type: (json['type'] ?? '').toString(),
        value: (json['value'] is int)
            ? (json['value'] ?? 0)
            : int.tryParse((json['value'] ?? '0').toString()) ?? 0,
        partId: (json['part_id'] ?? '').toString(),
        vendId: (json['vend_id'] ?? '').toString(),
        accId: json['acc_id']?.toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
        rating: json['rating']?.toString(),
        review: json['review']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'imp_id': impressionId,
        'doer_id': doerId,
        'type': type,
        'value': value,
        'part_id': partId,
        'vend_id': vendId,
        'acc_id': accId,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'rating': rating,
        'review': review,
      };
}

class PartsMakeModel extends PartsMakeEntity {
  const PartsMakeModel({
    required int id,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          makeId: makeId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartsMakeModel.fromJson(Map<String, dynamic> json) => PartsMakeModel(
        id: json['id'] ?? 0,
        makeId: (json['make_id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'make_id': makeId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class PartsModelData extends PartsModelEntity {
  const PartsModelData({
    required int id,
    required String modelId,
    required String makeId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          modelId: modelId,
          makeId: makeId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartsModelData.fromJson(Map<String, dynamic> json) => PartsModelData(
        id: json['id'] ?? 0,
        modelId: (json['model_id'] ?? '').toString(),
        makeId: (json['make_id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        createdAt: (json['created_at'] ?? '').toString(),
        updatedAt: (json['updated_at'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'model_id': modelId,
        'make_id': makeId,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
