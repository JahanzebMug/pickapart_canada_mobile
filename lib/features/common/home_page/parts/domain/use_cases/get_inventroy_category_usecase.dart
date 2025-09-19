import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/inventory_category_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class GetInventoryUseCase
    implements UseCase<InventoryCategoryEntity, NoParamsCC> {
  final SearchResultsHomePageRepository repository;

  GetInventoryUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, InventoryCategoryEntity>> call(NoParamsCC params) {
    return repository.getInventoryCategory();
  }
}

class NoParamsCC {
  NoParamsCC();
}
