// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fpdart/fpdart.dart';

import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/usecase/usecase.dart';
import 'package:picksapart/features/common/home_page/parts/domain/entities/send_part_request_entity.dart';
import 'package:picksapart/features/common/home_page/parts/domain/repositories/search_results_home_page_repository.dart';

class SendPartRequestUseCase
    implements UseCase<SendPartRequestEntity, SendPartRequestParams> {
  final SearchResultsHomePageRepository repository;

  SendPartRequestUseCase({
    required this.repository,
  });

  @override
  Future<Either<Failure, SendPartRequestEntity>> call(
      SendPartRequestParams params) {
    return repository.sendPartRequest(
        partId: params.partId,
        vendorId: params.vendorId,
        sendorAccId: params.sendorAccId,
        message: params.message);
  }
}

// no_params.dart

class SendPartRequestParams {
  final String partId;
  final String vendorId;
  final String sendorAccId;
  final String message;

  SendPartRequestParams(
      {required this.partId,
      required this.vendorId,
      required this.sendorAccId,
      required this.message});
}
