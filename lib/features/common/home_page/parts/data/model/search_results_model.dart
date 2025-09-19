import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';

/// Root Model
class SearchResultModel extends SearchResultEntity {
  const SearchResultModel({
    required bool status,
    required String message,
    required SearchResultDataEntity data,
  }) : super(status: status, message: message, data: data);

  factory SearchResultModel.fromJson(Map<String, dynamic> json) {
    return SearchResultModel(
      status: json['status'] ?? false,
      message: json['message']?.toString() ?? '',
      data: SearchResultDataModel.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': (data as SearchResultDataModel).toJson(),
    };
  }
}

/// Data Model
class SearchResultDataModel extends SearchResultDataEntity {
  const SearchResultDataModel({
    required int currentPage,
    required List<PartModel> parts,
    required String firstPageUrl,
    required int from,
    required int lastPage,
    required String lastPageUrl,
    required List<LinkModel> links,
    String? nextPageUrl,
    required String path,
    required int perPage,
    String? prevPageUrl,
    required int to,
    required int total,
  }) : super(
          currentPage: currentPage,
          parts: parts,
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

  factory SearchResultDataModel.fromJson(Map<String, dynamic> json) {
    return SearchResultDataModel(
      currentPage: json['current_page'] ?? 0,
      parts: json['data'] != null
          ? List<PartModel>.from(
              (json['data'] as List).map((x) => PartModel.fromJson(x)))
          : [],
      firstPageUrl: json['first_page_url']?.toString() ?? '',
      from: json['from'] ?? 0,
      lastPage: json['last_page'] ?? 0,
      lastPageUrl: json['last_page_url']?.toString() ?? '',
      links: json['links'] != null
          ? List<LinkModel>.from(
              (json['links'] as List).map((x) => LinkModel.fromJson(x)))
          : [],
      nextPageUrl: json['next_page_url']?.toString(),
      path: json['path']?.toString() ?? '',
      perPage: json['per_page'] ?? 0,
      prevPageUrl: json['prev_page_url']?.toString(),
      to: json['to'] ?? 0,
      total: json['total'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'data':
          List<dynamic>.from((parts as List<PartModel>).map((x) => x.toJson())),
      'first_page_url': firstPageUrl,
      'from': from,
      'last_page': lastPage,
      'last_page_url': lastPageUrl,
      'links':
          List<dynamic>.from((links as List<LinkModel>).map((x) => x.toJson())),
      'next_page_url': nextPageUrl,
      'path': path,
      'per_page': perPage,
      'prev_page_url': prevPageUrl,
      'to': to,
      'total': total,
    };
  }
}

/// Part Model
class PartModel extends PartEntity {
  const PartModel({
    required int id,
    required String inveId,
    required String partId,
    String? subVenId,
    required String vendId,
    required String makeId,
    required String modelId,
    required String catId,
    required String subCatId,
    required String stockId,
    required String quantity,
    dynamic price,
    required String year,
    required String salePrice,
    required String retailPrice,
    required String description,
    required String createdAt,
    required String updatedAt,
    InventoryModel? inventory,
    required VendorModel vendor,
    required List<ImageModel> image,
    required CarModelModel carModel,
    PartCategoryModel? partCategory,
    required ManufacturerModel manufacturer,
    required PartNameModel partName,
    required List<dynamic> membership,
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
          price: price,
          year: year,
          salePrice: salePrice,
          retailPrice: retailPrice,
          description: description,
          createdAt: createdAt,
          updatedAt: updatedAt,
          inventory: inventory,
          vendor: vendor,
          image: image,
          carModel: carModel,
          partCategory: partCategory,
          manufacturer: manufacturer,
          partName: partName,
          membership: membership,
        );

  factory PartModel.fromJson(Map<String, dynamic> json) {
    return PartModel(
      id: json['id'] ?? 0,
      inveId: json['inve_id']?.toString() ?? '',
      partId: json['part_id']?.toString() ?? '',
      subVenId: json['sub_ven_id']?.toString(),
      vendId: json['vend_id']?.toString() ?? '',
      makeId: json['make_id']?.toString() ?? '',
      modelId: json['model_id']?.toString() ?? '',
      catId: json['cat_id']?.toString() ?? '',
      subCatId: json['sub_cat_id']?.toString() ?? '',
      stockId: json['stock_id']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
      price: json['price'],
      // Convert year to string, even if it's null
      year: json['year']?.toString() ?? '',
      salePrice: json['sale_price']?.toString() ?? '',
      retailPrice: json['retail_price']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      inventory: json['inventory'] != null
          ? InventoryModel.fromJson(json['inventory'])
          : null,

      vendor: VendorModel.fromJson(json['vendor'] ?? {}),
      image: json['image'] != null
          ? List<ImageModel>.from(
              (json['image'] as List).map((x) => ImageModel.fromJson(x)))
          : [],
      carModel: CarModelModel.fromJson(json['car_model'] ?? {}),
      partCategory: json['part_category'] != null
          ? PartCategoryModel.fromJson(json['part_category'])
          : null,
      manufacturer: ManufacturerModel.fromJson(json['manufacturer'] ?? {}),
      partName: PartNameModel.fromJson(json['part_name'] ?? {}),
      membership: json['membership'] != null
          ? List<dynamic>.from(json['membership'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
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
      'price': price,
      'year': year,
      'sale_price': salePrice,
      'retail_price': retailPrice,
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'inventory': inventory,
      'vendor': (vendor as VendorModel).toJson(),
      'image': List<dynamic>.from(
          (image as List<ImageModel>).map((x) => x.toJson())),
      'car_model': (carModel as CarModelModel).toJson(),
      'part_category': partCategory != null
          ? (partCategory as PartCategoryModel).toJson()
          : null,
      'manufacturer': (manufacturer as ManufacturerModel).toJson(),
      'part_name': (partName as PartNameModel).toJson(),
      'membership': membership,
    };
  }
}

/// Vendor Model
class VendorModel extends VendorEntity {
  const VendorModel({
    required int id,
    required String accId,
    required String vendId,
    String? address,
    String? businessName,
    String? location,
    dynamic long,
    required String lat,
    String? community,
    String? officialEmail,
    String? officialPhone,
    String? ownerIdNumber,
    String? ownerIdFullName,
    String? tradeLicenseNumber,
    String? profileDocStateArrayId,
    String? statePosition,
    dynamic isOwner,
    dynamic iAdmitNotOwner,
    String? profileStateLable,
    dynamic filesIdArray,
    required int main,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          accId: accId,
          vendId: vendId,
          address: address,
          businessName: businessName,
          location: location,
          long: long,
          lat: lat,
          community: community,
          officialEmail: officialEmail,
          officialPhone: officialPhone,
          ownerIdNumber: ownerIdNumber,
          ownerIdFullName: ownerIdFullName,
          tradeLicenseNumber: tradeLicenseNumber,
          profileDocStateArrayId: profileDocStateArrayId,
          statePosition: statePosition,
          isOwner: isOwner,
          iAdmitNotOwner: iAdmitNotOwner,
          profileStateLable: profileStateLable,
          filesIdArray: filesIdArray,
          main: main,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'] ?? 0,
      accId: json['acc_id']?.toString() ?? '',
      vendId: json['vend_id']?.toString() ?? '',
      address: json['address']?.toString(),
      businessName: json['business_name']?.toString(),
      location: json['location']?.toString(),
      long: json['long'],
      lat: json['lat']?.toString() ?? '',
      community: json['community']?.toString(),
      officialEmail: json['official_email']?.toString(),
      officialPhone: json['official_phone']?.toString(),
      ownerIdNumber: json['owner_id_number']?.toString(),
      ownerIdFullName: json['owner_id_full_name']?.toString(),
      tradeLicenseNumber: json['trade_license_number']?.toString(),
      profileDocStateArrayId: json['profile_doc_state_array_id']?.toString(),
      statePosition: json['state_position']?.toString(),
      isOwner: json['isOwner'],
      iAdmitNotOwner: json['i_admit_not_owner'],
      profileStateLable: json['profile_state_lable']?.toString(),
      filesIdArray: json['files_id_array'],
      main: json['main'] ?? 0,
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'acc_id': accId,
      'vend_id': vendId,
      'address': address,
      'business_name': businessName,
      'location': location,
      'long': long,
      'lat': lat,
      'community': community,
      'official_email': officialEmail,
      'official_phone': officialPhone,
      'owner_id_number': ownerIdNumber,
      'owner_id_full_name': ownerIdFullName,
      'trade_license_number': tradeLicenseNumber,
      'profile_doc_state_array_id': profileDocStateArrayId,
      'state_position': statePosition,
      'isOwner': isOwner,
      'i_admit_not_owner': iAdmitNotOwner,
      'profile_state_lable': profileStateLable,
      'files_id_array': filesIdArray,
      'main': main,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Image Model
class ImageModel extends ImageEntity {
  const ImageModel({
    required int id,
    required String partId,
    required String fileId,
    String? description,
    required String fileName,
    required String filePath,
    required int fileSize,
    required String mediaType,
    dynamic uploadDate,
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
          uploadDate: uploadDate,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      id: json['id'] ?? 0,
      partId: json['part_id']?.toString() ?? '',
      fileId: json['file_id']?.toString() ?? '',
      description: json['description']?.toString(),
      fileName: json['file_name']?.toString() ?? '',
      filePath: json['file_path']?.toString() ?? '',
      fileSize: json['file_size'] ?? 0,
      mediaType: json['media_type']?.toString() ?? '',
      uploadDate: json['upload_date'],
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'part_id': partId,
      'file_id': fileId,
      'description': description,
      'file_name': fileName,
      'file_path': filePath,
      'file_size': fileSize,
      'media_type': mediaType,
      'upload_date': uploadDate,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Car Model Model
class CarModelModel extends CarModelEntity {
  const CarModelModel({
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

  factory CarModelModel.fromJson(Map<String, dynamic> json) {
    return CarModelModel(
      id: json['id'] ?? 0,
      modelId: json['model_id']?.toString() ?? '',
      makeId: json['make_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'model_id': modelId,
      'make_id': makeId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Part Category Model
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
      catId: json['cat_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cat_id': catId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Manufacturer Model
class ManufacturerModel extends ManufacturerEntity {
  const ManufacturerModel({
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

  factory ManufacturerModel.fromJson(Map<String, dynamic> json) {
    return ManufacturerModel(
      id: json['id'] ?? 0,
      makeId: json['make_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'make_id': makeId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Part Name Model
class PartNameModel extends PartNameEntity {
  const PartNameModel({
    required int id,
    required String modelPartId,
    required String catId,
    required String name,
    required String createdAt,
    required String updatedAt,
  }) : super(
          id: id,
          modelPartId: modelPartId,
          catId: catId,
          name: name,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PartNameModel.fromJson(Map<String, dynamic> json) {
    return PartNameModel(
      id: json['id'] ?? 0,
      modelPartId: json['model_part_id']?.toString() ?? '',
      catId: json['cat_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'model_part_id': modelPartId,
      'cat_id': catId,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Link Model
class LinkModel extends LinkEntity {
  const LinkModel({
    String? url,
    required String label,
    required bool active,
  }) : super(url: url, label: label, active: active);

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    return LinkModel(
      url: json['url']?.toString(),
      label: json['label']?.toString() ?? '',
      active: json['active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
      'active': active,
    };
  }
}

class InventoryModel extends InventoryEntity {
  const InventoryModel({
    required int id,
    required String inveId,
    required String vendId,
    required String inveClass,
    required String createdAt,
    String? updatedAt,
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
      inveId: json['inve_id']?.toString() ?? '',
      vendId: json['vend_id']?.toString() ?? '',
      inveClass: json['inve_class']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'inve_id': inveId,
      'vend_id': vendId,
      'inve_class': inveClass,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
