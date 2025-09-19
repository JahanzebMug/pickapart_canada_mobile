import 'package:equatable/equatable.dart';

class GetPartListChannelAccessEntity extends Equatable {
  final bool status;
  final String message;
  final String channelName;
  final int channelFrequency;

  const GetPartListChannelAccessEntity({
    required this.status,
    required this.message,
    required this.channelName,
    required this.channelFrequency,
  });

  @override
  List<Object?> get props => [status, message, channelName, channelFrequency];
}
