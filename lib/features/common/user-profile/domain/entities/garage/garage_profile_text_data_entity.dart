import 'package:equatable/equatable.dart';

class GarageProfileEntity extends Equatable {
  final bool status;
  final String message;
  final String graId;

  const GarageProfileEntity({
    required this.status,
    required this.message,
    required this.graId,
  });

  @override
  List<Object?> get props => [status, message, graId];
}