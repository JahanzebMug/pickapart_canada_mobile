import 'package:equatable/equatable.dart';

class SendPartRequestEntity extends Equatable {
  final bool status;
  final String message;
  final RequestData data;

  const SendPartRequestEntity({
    required this.status,
    required this.message,
    required this.data,
  });

  @override
  List<Object?> get props => [status, message, data];
}

class RequestData extends Equatable {
  final String requestId;

  const RequestData({required this.requestId});

  @override
  List<Object?> get props => [requestId];
}
