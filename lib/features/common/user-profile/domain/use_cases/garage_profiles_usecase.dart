// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profiles_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';

class GarageProfilesUseCase
    implements UseCase<GarageProfilesEntity, GarageProfilesParams> {
  UserProfileRepository userProfileRepository;

  GarageProfilesUseCase({required this.userProfileRepository});

  @override
  Future<Either<Failure, GarageProfilesEntity>> call(params) {
    return userProfileRepository.garageProfiles(
        accountIg: params.accountId, garageId: params.garageId);
  }
}

class GarageProfilesParams {
  String accountId;
  String? garageId;
  GarageProfilesParams({required this.accountId, this.garageId});
}
