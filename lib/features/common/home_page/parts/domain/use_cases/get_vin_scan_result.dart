// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vin_scaned_entiy.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class GetVinScannedResultUseCase
    implements UseCase<VinScanEntity, ScanVinParams> {
  final SearchResultsHomePageRepository repository;

  GetVinScannedResultUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, VinScanEntity>> call(ScanVinParams params) {
    return repository.getVinScannedResult(vinNumber: params.vinNumber);
  }
}

// no_params.dart

class ScanVinParams {
  final String vinNumber;
  ScanVinParams({
    required this.vinNumber,
  });
}
