class VendorProfileFileDataEntity {
  bool? status;
  String? message;
  UploadedFilesState? uploadedFilesState;

  VendorProfileFileDataEntity({
    this.status,
    this.message,
    this.uploadedFilesState,
  });
}

class UploadedFilesState {
  Map<String, Account>? account;
  Map<String, Account>? profile;

  UploadedFilesState({
    this.account,
    this.profile,
  });
}

class Account {
  bool? uploaded;
  String? url;
  String? mediaType;
  int? fileSize;

  Account({
    this.uploaded,
    this.url,
    this.mediaType,
    this.fileSize,
  });
}
