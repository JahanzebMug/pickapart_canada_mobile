// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profile_text_data_entity.dart';
import 'package:picksapart/features/common/user-profile/domain/repositories/user_profile_repository.dart';

class GarageProfileTextDataUseCase
    implements UseCase<GarageProfileEntity, GarageProfileTextDataParams> {
  UserProfileRepository userProfileRepository;

  GarageProfileTextDataUseCase({required this.userProfileRepository});

  @override
  Future<Either<Failure, GarageProfileEntity>> call(
      GarageProfileTextDataParams params) {
    return userProfileRepository.addGarageProfileTextData(
        accId: params.accId,
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phone: params.phone,
        garageEmail: params.garageEmail,
        businessPhone: params.businessPhone,
        garageName: params.garageName,
        accountType: params.accountType,
        location: params.location,
        long: params.long,
        lat: params.lat,
        garageLocation: params.garageLocation,
        country: params.country,
        address: params.address,
        iAgreeToTerms: params.iAgreeToTerms,
        callType: params.callType);
  }
}

class GarageProfileTextDataParams {
  String accId;
  String firstName;
  String lastName;
  String email;
  String phone;
  String garageEmail;
  String businessPhone;
  String garageName;
  String accountType;
  String location;
  String long;
  String lat;
  String garageLocation;
  String country;
  String address;
  String callType;
  int iAgreeToTerms;
  GarageProfileTextDataParams(
      {required this.accId,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.phone,
      required this.garageEmail,
      required this.businessPhone,
      required this.garageName,
      required this.accountType,
      required this.location,
      required this.long,
      required this.lat,
      required this.garageLocation,
      required this.country,
      required this.address,
      required this.iAgreeToTerms,
      required this.callType});
}
