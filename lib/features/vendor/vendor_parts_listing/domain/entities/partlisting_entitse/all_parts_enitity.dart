import 'package:equatable/equatable.dart';

class AllPartsEntity extends Equatable {
  final int currentPage;
  final List<PartDataEntity> data;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<LinkEntity> links;
  final String nextPageUrl;
  final String path;
  final int perPage;
  final String prevPageUrl;
  final int to;
  final int total;

  const AllPartsEntity({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    required this.nextPageUrl,
    required this.path,
    required this.perPage,
    required this.prevPageUrl,
    required this.to,
    required this.total,
  });

  @override
  List<Object?> get props => [
        currentPage,
        data,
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

class PartDataEntity extends Equatable {
  final int id;
  final String inveId;
  final String partId;
  final String subVenId;
  final String vendId;
  final String makeId;
  final String modelId;
  final String catId;
  final String subCatId;
  final String stockId;
  final String quantity;
  final String year;
  final String salePrice;
  final String retailPrice;
  final String description;
  final InventoryEntity inventory;
  final VendorEntity vendor;
  final List<PartImageEntity> image;
  final PartCategoryEntity partCategory;
  final PartNameEntity partName;

  const PartDataEntity({
    required this.id,
    required this.inveId,
    required this.partId,
    required this.subVenId,
    required this.vendId,
    required this.makeId,
    required this.modelId,
    required this.catId,
    required this.subCatId,
    required this.stockId,
    required this.quantity,
    required this.year,
    required this.salePrice,
    required this.retailPrice,
    required this.description,
    required this.inventory,
    required this.vendor,
    required this.image,
    required this.partCategory,
    required this.partName,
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
        year,
        salePrice,
        retailPrice,
        description,
        inventory,
        vendor,
        image,
        partCategory,
        partName,
      ];
}

class InventoryEntity extends Equatable {
  final int id;
  final String inveId;
  final String vendId;
  final String inveClass;
  final String createdAt;
  final String updatedAt;

  const InventoryEntity({
    required this.id,
    required this.inveId,
    required this.vendId,
    required this.inveClass,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [id, inveId, vendId, inveClass, createdAt, updatedAt];
}

class VendorEntity extends Equatable {
  final int id;
  final String accId;
  final String vendId;
  final String address;
  final String businessName;
  final String location;
  final String long;
  final String lat;
  final String country;
  final String officialEmail;
  final String officialPhone;
  final bool isOwner;
  final bool iAdmitNotOwner;
  final int main;
  final int totalListing;
  final String createdAt;
  final String updatedAt;
  final String? ownerIdNumber;
  final String? ownerIdFullName;
  final String? tradeLicenseNumber;
  final String? profileDocStateArrayId;
  final String? statePosition;
  final String? profileStateLable;
  final String? stateId;
  final int? totalListingConver;
  final String? listingPerformance;
  final int? totalImperssions;
  final int? totalClikcs;
  final int? totalBranches;
  final int? totalListingRequested;

  const VendorEntity({
    required this.id,
    required this.accId,
    required this.vendId,
    required this.address,
    required this.businessName,
    required this.location,
    required this.long,
    required this.lat,
    required this.country,
    required this.officialEmail,
    required this.officialPhone,
    required this.isOwner,
    required this.iAdmitNotOwner,
    required this.main,
    required this.totalListing,
    required this.createdAt,
    required this.updatedAt,
    this.ownerIdNumber,
    this.ownerIdFullName,
    this.tradeLicenseNumber,
    this.profileDocStateArrayId,
    this.statePosition,
    this.profileStateLable,
    this.stateId,
    this.totalListingConver,
    this.listingPerformance,
    this.totalImperssions,
    this.totalClikcs,
    this.totalBranches,
    this.totalListingRequested,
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
        country,
        officialEmail,
        officialPhone,
        isOwner,
        iAdmitNotOwner,
        main,
        totalListing,
        createdAt,
        updatedAt,
        ownerIdNumber,
        ownerIdFullName,
        tradeLicenseNumber,
        profileDocStateArrayId,
        statePosition,
        profileStateLable,
        stateId,
        totalListingConver,
        listingPerformance,
        totalImperssions,
        totalClikcs,
        totalBranches,
        totalListingRequested,
      ];
}

class PartImageEntity extends Equatable {
  final int id;
  final String partId;
  final String fileId;
  final String description;
  final String fileName;
  final String filePath;
  final int fileSize;
  final String mediaType;
  final bool uploaded;
  final String createdAt;
  final String updatedAt;

  const PartImageEntity({
    required this.id,
    required this.partId,
    required this.fileId,
    required this.description,
    required this.fileName,
    required this.filePath,
    required this.fileSize,
    required this.mediaType,
    required this.uploaded,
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
        uploaded,
        createdAt,
        updatedAt,
      ];
}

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

class PartNameEntity extends Equatable {
  final int id;
  final String catId;
  final String partNameId;
  final String name;
  final String createdAt;
  final String updatedAt;

  const PartNameEntity({
    required this.id,
    required this.catId,
    required this.partNameId,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [id, catId, partNameId, name, createdAt, updatedAt];
}

class LinkEntity extends Equatable {
  final String url;
  final String label;
  final bool active;

  const LinkEntity({
    required this.url,
    required this.label,
    required this.active,
  });

  @override
  List<Object?> get props => [url, label, active];
}
