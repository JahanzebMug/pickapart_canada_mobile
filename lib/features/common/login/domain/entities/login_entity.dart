class LoginEntity  {
  bool status;
  String message;
  int code;
  String token;
  String sessionId;
  Account account;

  LoginEntity({
    required this.status,
    required this.message,
    required this.code,
    required this.token,
    required this.sessionId,
    required this.account,
  });
}

class Account {
  String profileUrl;
  String firstName;
  String lastName;
  String accountType;
  String email;
  String phone;
  String accId;
  String vendorID;
  SystemState actionState; // 🔁 CHANGED from List<dynamic> to SystemState
  SystemState systemState;
  List<dynamic> accessArray;

  Account({
    required this.profileUrl,
    required this.firstName,
    required this.lastName,
    required this.accountType,
    required this.actionState, // 🔁 updated type
    required this.systemState,
    required this.accessArray,
    required this.email,
    required this.phone,
    required this.accId,
    required this.vendorID,
  });
}

class SystemState {
  String reason;
  String stateCode;
  String stateName;
  String accountType;
  DateTime timePeriod;

  SystemState({
    required this.reason,
    required this.stateCode,
    required this.stateName,
    required this.accountType,
    required this.timePeriod,
  });
}
