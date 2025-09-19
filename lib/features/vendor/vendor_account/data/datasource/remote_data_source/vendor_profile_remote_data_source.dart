import 'package:picksapart/core/error/failure.dart';
import 'package:picksapart/core/network/dio_client.dart';
import 'package:picksapart/core/network/list_api.dart';
import 'package:picksapart/features/vendor/vendor_account/data/model/get_profile_by_entity_model.dart';
import 'package:picksapart/features/vendor/vendor_account/data/model/vendor_profile_model.dart';

abstract interface class VendorAccountRemoteDataSource {
  Future<VendorProfileResponseModel> vendorProfiles({
    required String accountId,
    String? vendorId,
  });

  Future<GetProfileByIdModel> getProfileById({
    required String accountId,
  });
}

class VendorAccountRemoteDataSourceImple
    implements VendorAccountRemoteDataSource {
  final DioClient dioClient;

  VendorAccountRemoteDataSourceImple({required this.dioClient});
  @override
  Future<VendorProfileResponseModel> vendorProfiles(
      {required String accountId, String? vendorId}) async {
    Map<String, String> data = {"acc_id": accountId, "vend_id": vendorId ?? ""};
    var url = ListAPI.getVendorProfiles;

    final result = await dioClient.postRequest<VendorProfileResponseModel>(url,
        data: data, converter: (response) {
      return VendorProfileResponseModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message);
      } else {
        return respose;
      }
    });
  }

  @override
  Future<GetProfileByIdModel> getProfileById(
      {required String accountId}) async {
    var url = "${ListAPI.getProfileById}?acc_id=$accountId";

    final result = await dioClient.getRequest(url, converter: (response) {
      return GetProfileByIdModel.fromJson(response);
    });

    return result.fold((l) {
      throw ServerException(false, l.toString());
    }, (respose) {
      if (respose.status == false) {
        throw ServerException(false, respose.message);
      } else {
        return respose;
      }
    });
  }
}
