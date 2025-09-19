import 'package:picksapart/features/common/home_page/parts/domain/entities/set_part_impression_entity.dart';

class SetPartImpressionModel extends SetPartImpressionEntity {
  const SetPartImpressionModel({
    required bool status,
    required String message,
    required List<dynamic> data,
  }) : super(
          status: status,
          message: message,
          data: data,
        );

  factory SetPartImpressionModel.fromJson(Map<String, dynamic> json) {
    return SetPartImpressionModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }
}
