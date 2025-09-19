import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/partlisting_entitse/part_list_channel_access_entity.dart';

class GetPartListChannelAccessModel extends GetPartListChannelAccessEntity {
  const GetPartListChannelAccessModel({
    required bool status,
    required String message,
    required String channelName,
    required int channelFrequency,
  }) : super(
          status: status,
          message: message,
          channelName: channelName,
          channelFrequency: channelFrequency,
        );

  factory GetPartListChannelAccessModel.fromJson(Map<String, dynamic> json) {
    return GetPartListChannelAccessModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      channelName: json['channel_name'] ?? '',
      channelFrequency: json['channel_frequency'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'channel_name': channelName,
      'channel_frequency': channelFrequency,
    };
  }
}
