import 'package:equatable/equatable.dart';

class UpdateFcmEntity extends Equatable {
  final bool status;
  final String message;

  const UpdateFcmEntity({
    required this.status,
    required this.message,
  });

  @override
  List<Object?> get props => [status, message];
}
