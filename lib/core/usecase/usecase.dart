import 'package:fpdart/fpdart.dart';
import '../error/failure.dart';

abstract class UseCase<SuccessType, Params> {
  Future<Either<Failure, SuccessType>> call(Params params);
}

// For Stream-based use cases
abstract class UseCaseStream<SuccessType, Params> {
  Stream<Either<Failure, SuccessType>> call(Params params);
}

class NoParams {}
