import 'package:picksapart/features/common/home_page/parts/domain/entities/send_part_request_entity.dart';

class SendPartRequestModel extends SendPartRequestEntity {
  const SendPartRequestModel({
    required bool status,
    required String message,
    required RequestDataModel data,
  }) : super(status: status, message: message, data: data);

  factory SendPartRequestModel.fromJson(Map<String, dynamic> json) {
    return SendPartRequestModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: RequestDataModel.fromJson(json['data'] ?? {}),
    );
  }
}

class RequestDataModel extends RequestData {
  const RequestDataModel({required String requestId})
      : super(requestId: requestId);

  factory RequestDataModel.fromJson(Map<String, dynamic> json) {
    return RequestDataModel(
      requestId: json['request_id'] ?? '',
    );
  }
}
