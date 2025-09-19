import 'package:picksapart/features/common/login/domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({
    required bool status,
    required String message,
    required int code,
    required String token,
    required String sessionId,
    required AccountModel account,
  }) : super(
          status: status,
          message: message,
          code: code,
          token: token,
          sessionId: sessionId,
          account: account,
        );

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json['status'] ?? false,
      message: json['message'] ?? "",
      code: json['code'] ?? 0,
      token: json['token'] ?? "",
      sessionId: json['session_id'] ?? "",
      account: AccountModel.fromJson(json['account'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'code': code,
      'token': token,
      'session_id': sessionId,
      'account': (account as AccountModel).toJson(),
    };
  }
}

class AccountModel extends Account {
  AccountModel({
    required String profileUrl,
    required String firstName,
    required String lastName,
    required String accountType,
    required ActionStateModel actionState,
    required SystemStateModel systemState,
    required List<dynamic> accessArray,
    required String email,
    required String phone,
    required String accId,
    required String vendorID,
  }) : super(
          profileUrl: profileUrl,
          firstName: firstName,
          lastName: lastName,
          accountType: accountType,
          actionState: actionState,
          systemState: systemState,
          accessArray: accessArray,
          email: email,
          phone: phone,
          accId: accId,
          vendorID: vendorID,
        );

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    final dynamic rawActionState = json['action_state'];

    ActionStateModel parsedActionState;

    if (rawActionState is Map<String, dynamic>) {
      parsedActionState = ActionStateModel.fromJson(rawActionState);
    } else if (rawActionState is List && rawActionState.isNotEmpty) {
      parsedActionState = ActionStateModel.fromJson(rawActionState.first);
    } else {
      parsedActionState = ActionStateModel(
        reason: "",
        stateCode: "",
        stateName: "",
        accountType: "",
        timePeriod: DateTime.now(),
      );
    }

    return AccountModel(
      profileUrl: json['profile_url'],
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      accountType: json['account_type'] ?? "",
      actionState: parsedActionState,
      systemState: SystemStateModel.fromJson(json['system_state'] ?? {}),
      accessArray: json['access_array'] ?? [],
      email: json['email'] ?? "",
      phone: json['phone'] ?? "",
      accId: json['acc_id'] ?? "",
      vendorID: json['vend_id'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile_url': profileUrl,
      'firstName': firstName,
      'lastName': lastName,
      'account_type': accountType,
      'action_state': (actionState as ActionStateModel).toJson(),
      'system_state': (systemState as SystemStateModel).toJson(),
      'access_array': accessArray,
      'email': email,
      'phone': phone,
      'acc_id': accId,
      'vend_id': vendorID,
    };
  }
}

class SystemStateModel extends SystemState {
  SystemStateModel({
    required String reason,
    required String stateCode,
    required String stateName,
    required String accountType,
    required DateTime timePeriod,
  }) : super(
          reason: reason,
          stateCode: stateCode,
          stateName: stateName,
          accountType: accountType,
          timePeriod: timePeriod,
        );

  factory SystemStateModel.fromJson(Map<String, dynamic> json) {
    return SystemStateModel(
      reason: json['reason'] ?? "",
      stateCode: json['state_code'] ?? "",
      stateName: json['state_name'] ?? "",
      accountType: json['account_type'] ?? "",
      timePeriod: json['time_period'] != null
          ? DateTime.parse(json['time_period'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
      'state_code': stateCode,
      'state_name': stateName,
      'account_type': accountType,
      'time_period': timePeriod.toIso8601String(),
    };
  }
}

class ActionStateModel extends SystemState {
  ActionStateModel({
    required String reason,
    required String stateCode,
    required String stateName,
    required String accountType,
    required DateTime timePeriod,
  }) : super(
          reason: reason,
          stateCode: stateCode,
          stateName: stateName,
          accountType: accountType,
          timePeriod: timePeriod,
        );

  factory ActionStateModel.fromJson(Map<String, dynamic> json) {
    return ActionStateModel(
      reason: json['reason'] ?? "",
      stateCode: json['state_code'] ?? "",
      stateName: json['state_name'] ?? "",
      accountType: json['account_type'] ?? "",
      timePeriod: json['time_period'] != null
          ? DateTime.parse(json['time_period'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
      'state_code': stateCode,
      'state_name': stateName,
      'account_type': accountType,
      'time_period': timePeriod.toIso8601String(),
    };
  }
}
