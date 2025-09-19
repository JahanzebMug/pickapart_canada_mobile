import 'package:equatable/equatable.dart';

class SetPartImpressionEntity extends Equatable {
  final bool status;
  final String message;
  final List<dynamic> data;
  const SetPartImpressionEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object> get props => [status, message, data];
}
