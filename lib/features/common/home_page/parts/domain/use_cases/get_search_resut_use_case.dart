import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/search_result_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class GetSearchResultsUseCase
    implements UseCase<SearchResultEntity, GetSearchResultParams> {
  final SearchResultsHomePageRepository repository;

  GetSearchResultsUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, SearchResultEntity>> call(
      GetSearchResultParams params) {
    return repository.getSearchResults(
        pageNo: params.pageNo,
        pageLength: params.pageLength,
        makeId: params.makeId,
        modelId: params.modelId,
        partId: params.partId,
        subPartId: params.subPartId,
        year: params.year,
        stateName: params.stateName,
        sortBy: params.sortBy,
        location: params.location,
        country: params.country,
        lat: params.lat,
        long: params.long,
        disValue: params.disValue,
        inventoryClass: params.inventoryClass);
  }
}

class GetSearchResultParams {
  final int pageNo;
  final int pageLength;
  final String makeId;
  final String modelId;
  final String partId;
  final String subPartId;
  final String year;
  final String stateName;
  final String sortBy;
  final String location;
  final String country;
  final String long;
  final String lat;
  final String disValue;
  final String inventoryClass;

  GetSearchResultParams({
    required this.pageLength,
    required this.pageNo,
    required this.makeId,
    required this.modelId,
    required this.partId,
    required this.subPartId,
    required this.year,
    required this.stateName,
    required this.sortBy,
    required this.location,
    required this.country,
    required this.long,
    required this.lat,
    required this.disValue,
    required this.inventoryClass,
  });
}
