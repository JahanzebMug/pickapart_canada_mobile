import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/vehicle_parts_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class GetPartCategoryUseCase
    implements UseCase<VehiclePartsEntity, NoParamsParts> {
  final SearchResultsHomePageRepository repository;

  GetPartCategoryUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, VehiclePartsEntity>> call(NoParamsParts params) {
    return repository.getPartCategorise();
  }
}

// no_params.dart

class NoParamsParts {
  const NoParamsParts();
}
