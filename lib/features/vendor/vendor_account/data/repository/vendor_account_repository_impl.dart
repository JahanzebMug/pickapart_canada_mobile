// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/features/vendor/vendor_account/data/datasource/remote_data_source/vendor_profile_remote_data_source.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/get_profile_by_id_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/entities/vendor_profile_entity.dart';
import 'package:picksapart/features/vendor/vendor_account/domain/repositories/vendor_account_repository.dart';

class VendorProfileRepositoryImple implements VendorAccountRepository {
  final VendorAccountRemoteDataSource vendorAccountRemoteDataSource;
  VendorProfileRepositoryImple({
    required this.vendorAccountRemoteDataSource,
  });

  @override
  Future<Either<Failure, VendorProfileResponseEntity>> vendorProfiles(
      {required String accountId, String? vendorId}) async {
    try {
      final result = await vendorAccountRemoteDataSource.vendorProfiles(
          accountId: accountId, vendorId: vendorId);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }

  @override
  Future<Either<Failure, GetProfileByIdEntity>> getProfileById(
      {required String accountId}) async {
    try {
      final result = await vendorAccountRemoteDataSource.getProfileById(
          accountId: accountId);

      return right(result);
    } on ServerException catch (e) {
      debugPrint('ServerException: ${e.message}');
      return Left(ServerFailure(e.message));
    } on Exception catch (e) {
      debugPrint('Unexpected exception: $e');
      return Left(ServerFailure('General error occurred'));
    }
  }
}
