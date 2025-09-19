// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_upload_profile_file_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';

class GarageProfileFileDataUseCase
    implements
        UseCase<GarageProfileUploadFileDataEntity,
            GarageProfileFIleDataParams> {
  UserProfileRepository userProfileRepository;

  GarageProfileFileDataUseCase({required this.userProfileRepository});

  @override
  Future<Either<Failure, GarageProfileUploadFileDataEntity>> call(params) {
    return userProfileRepository.uploadGarageProfileFileData(
        protocolJson: params.protocolJson,
        fileExpiryJson: params.fileExpiryJson,
        accountZipBytes: params.accountZipBytes,
        profileZipBytes: params.profileZipBytes);
  }
}

class GarageProfileFIleDataParams {
  Map<String, String> protocolJson;
  Map<String, String> fileExpiryJson;
  Uint8List accountZipBytes;
  Uint8List profileZipBytes;
  GarageProfileFIleDataParams(
      {required this.protocolJson,
      required this.fileExpiryJson,
      required this.accountZipBytes,
      required this.profileZipBytes});
}
