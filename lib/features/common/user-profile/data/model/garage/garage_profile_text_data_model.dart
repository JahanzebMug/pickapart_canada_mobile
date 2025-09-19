import 'package:picksapart/features/common/user-profile/domain/entities/garage/garage_profile_text_data_entity.dart';

class GarageProfileModel extends GarageProfileEntity {
  const GarageProfileModel({
    required bool status,
    required String message,
    required String graId,
  }) : super(status: status, message: message, graId: graId);

  factory GarageProfileModel.fromJson(Map<String, dynamic> json) {
    return GarageProfileModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      graId: json['data'] != null ? json['data']['gra_id'] ?? '' : '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": {"gra_id": graId},
    };
  }
}
