import 'package:fpdart/fpdart.dart';
import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/set_part_impression_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class SetPartImpressionUseCase
    implements UseCase<SetPartImpressionEntity, SetPartImpressionParams> {
  final SearchResultsHomePageRepository repository;

  SetPartImpressionUseCase({required this.repository});

  @override
  Future<Either<Failure, SetPartImpressionEntity>> call(
      SetPartImpressionParams params) {
    return repository.setPartImpression(
      doerId: params.doerId,
      partId: params.partId,
      vendId: params.vendId,
      accId: params.accId,
      type: params.type,
      value: params.value,
    );
  }
}

class SetPartImpressionParams {
  final String doerId;
  final String partId;
  final String vendId;
  final String accId;
  final String type;
  final int value;

  SetPartImpressionParams({
    required this.doerId,
    required this.partId,
    required this.vendId,
    required this.accId,
    required this.type,
    required this.value,
  });
}
