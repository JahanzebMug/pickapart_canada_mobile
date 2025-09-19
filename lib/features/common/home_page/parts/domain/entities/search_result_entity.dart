import 'package:equatable/equatable.dart';

/// Root Entity
class SearchResultEntity extends Equatable {
  final bool status;
  final String message;
  final SearchResultDataEntity data;

  const SearchResultEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

/// Data Entity (with pagination info and list of parts)
class SearchResultDataEntity extends Equatable {
  final int currentPage;
  final List<PartEntity> parts; // renamed from 'data' for clarity
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<LinkEntity> links;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  const SearchResultDataEntity({
    required this.currentPage,
    required this.parts,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    required this.to,
    required this.total,
  });

  @override
  List<Object?> get props => [
        currentPage,
        parts,
        firstPageUrl,
        from,
        lastPage,
        lastPageUrl,
        links,
        nextPageUrl,
        path,
        perPage,
        prevPageUrl,
        to,
        total,
      ];
}

/// Part Entity
class PartEntity extends Equatable {
  final int id;
  final String inveId;
  final String partId;
  final String? subVenId;
  final String vendId;
  final String makeId;
  final String modelId;
  final String catId;
  final String subCatId;
  final String stockId;
  final String quantity;
  final dynamic price;
  final String year;
  final String salePrice;
  final String retailPrice;
  final String description;
  final String createdAt;
  final String updatedAt;
  final InventoryEntity? inventory;
  final VendorEntity vendor;
  final List<ImageEntity> image;
  final CarModelEntity carModel;
  final PartCategoryEntity? partCategory;
  final ManufacturerEntity manufacturer;
  final PartNameEntity partName;
  final List<dynamic> membership;

  const PartEntity({
    required this.id,
    required this.inveId,
    required this.partId,
    this.subVenId,
    required this.vendId,
    required this.makeId,
    required this.modelId,
    required this.catId,
    required this.subCatId,
    required this.stockId,
    required this.quantity,
    this.price,
    required this.year,
    required this.salePrice,
    required this.retailPrice,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    this.inventory,
    required this.vendor,
    required this.image,
    required this.carModel,
    this.partCategory,
    required this.manufacturer,
    required this.partName,
    required this.membership,
  });

  @override
  List<Object?> get props => [
        id,
        inveId,
        partId,
        subVenId,
        vendId,
        makeId,
        modelId,
        catId,
        subCatId,
        stockId,
        quantity,
        price,
        year,
        salePrice,
        retailPrice,
        description,
        createdAt,
        updatedAt,
        inventory,
        vendor,
        image,
        carModel,
        partCategory,
        manufacturer,
        partName,
        membership,
      ];
}

/// Vendor Entity
class VendorEntity extends Equatable {
  final int id;
  final String accId;
  final String vendId;
  final String? address;
  final String? businessName;
  final String? location;
  final String? long;
  final String? lat;
  final String? community;
  final String? officialEmail;
  final String? officialPhone;
  final String? ownerIdNumber;
  final String? ownerIdFullName;
  final String? tradeLicenseNumber;
  final String? profileDocStateArrayId;
  final String? statePosition;
  final dynamic isOwner;
  final dynamic iAdmitNotOwner;
  final String? profileStateLable;
  final dynamic filesIdArray;
  final int main;
  final String createdAt;
  final String updatedAt;

  const VendorEntity({
    required this.id,
    required this.accId,
    required this.vendId,
    this.address,
    this.businessName,
    this.location,
    this.long,
    required this.lat,
    this.community,
    this.officialEmail,
    this.officialPhone,
    this.ownerIdNumber,
    this.ownerIdFullName,
    this.tradeLicenseNumber,
    this.profileDocStateArrayId,
    this.statePosition,
    this.isOwner,
    this.iAdmitNotOwner,
    this.profileStateLable,
    this.filesIdArray,
    required this.main,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        accId,
        vendId,
        address,
        businessName,
        location,
        long,
        lat,
        community,
        officialEmail,
        officialPhone,
        ownerIdNumber,
        ownerIdFullName,
        tradeLicenseNumber,
        profileDocStateArrayId,
        statePosition,
        isOwner,
        iAdmitNotOwner,
        profileStateLable,
        filesIdArray,
        main,
        createdAt,
        updatedAt,
      ];
}

/// Image Entity
class ImageEntity extends Equatable {
  final int id;
  final String partId;
  final String fileId;
  final String? description;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String mediaType;
  final dynamic uploadDate;
  final String createdAt;
  final String updatedAt;

  const ImageEntity({
    required this.id,
    required this.partId,
    required this.fileId,
    this.description,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.mediaType,
    this.uploadDate,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        partId,
        fileId,
        description,
        fileName,
        filePath,
        fileSize,
        mediaType,
        uploadDate,
        createdAt,
        updatedAt,
      ];
}

/// Car Model Entity
class CarModelEntity extends Equatable {
  final int id;
  final String modelId;
  final String makeId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const CarModelEntity({
    required this.id,
    required this.modelId,
    required this.makeId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, modelId, makeId, name, createdAt, updatedAt];
}

/// Part Category Entity
class PartCategoryEntity extends Equatable {
  final int id;
  final String catId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const PartCategoryEntity({
    required this.id,
    required this.catId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, catId, name, createdAt, updatedAt];
}

/// Manufacturer Entity
class ManufacturerEntity extends Equatable {
  final int id;
  final String makeId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const ManufacturerEntity({
    required this.id,
    required this.makeId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, makeId, name, createdAt, updatedAt];
}

/// Part Name Entity
class PartNameEntity extends Equatable {
  final int id;
  final String modelPartId;
  final String catId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const PartNameEntity({
    required this.id,
    required this.modelPartId,
    required this.catId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [id, modelPartId, catId, name, createdAt, updatedAt];
}

/// Link Entity (for pagination links)
class LinkEntity extends Equatable {
  final String? url;
  final String label;
  final bool active;

  const LinkEntity({
    this.url,
    required this.label,
    required this.active,
  });

  @override
  List<Object?> get props => [url, label, active];
}

/// Inventory Entity
class InventoryEntity extends Equatable {
  final int id;
  final String inveId;
  final String vendId;
  final String inveClass;
  final String createdAt;
  final String? updatedAt;

  const InventoryEntity({
    required this.id,
    required this.inveId,
    required this.vendId,
    required this.inveClass,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        inveId,
        vendId,
        inveClass,
        createdAt,
        updatedAt,
      ];
}
