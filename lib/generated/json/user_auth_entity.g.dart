import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/user_auth_entity.dart';

UserAuthEntity $UserAuthEntityFromJson(Map<String, dynamic> json) {
  final UserAuthEntity userAuthEntity = UserAuthEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    userAuthEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    userAuthEntity.message = message;
  }
  final UserAuthLogindetails? logindetails = jsonConvert.convert<
      UserAuthLogindetails>(json['logindetails']);
  if (logindetails != null) {
    userAuthEntity.logindetails = logindetails;
  }
  return userAuthEntity;
}

Map<String, dynamic> $UserAuthEntityToJson(UserAuthEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['logindetails'] = entity.logindetails?.toJson();
  return data;
}

extension UserAuthEntityExtension on UserAuthEntity {
  UserAuthEntity copyWith({
    String? response,
    String? message,
    UserAuthLogindetails? logindetails,
  }) {
    return UserAuthEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..logindetails = logindetails ?? this.logindetails;
  }
}

UserAuthLogindetails $UserAuthLogindetailsFromJson(Map<String, dynamic> json) {
  final UserAuthLogindetails userAuthLogindetails = UserAuthLogindetails();
  final String? token = jsonConvert.convert<String>(json['token']);
  if (token != null) {
    userAuthLogindetails.token = token;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    userAuthLogindetails.username = username;
  }
  final String? loginId = jsonConvert.convert<String>(json['login_id']);
  if (loginId != null) {
    userAuthLogindetails.loginId = loginId;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    userAuthLogindetails.type = type;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    userAuthLogindetails.status = status;
  }
  final String? profileid = jsonConvert.convert<String>(json['profileid']);
  if (profileid != null) {
    userAuthLogindetails.profileid = profileid;
  }
  final String? tokenExpiry = jsonConvert.convert<String>(json['token_expiry']);
  if (tokenExpiry != null) {
    userAuthLogindetails.tokenExpiry = tokenExpiry;
  }
  final String? expiryTime = jsonConvert.convert<String>(json['expiry_time']);
  if (expiryTime != null) {
    userAuthLogindetails.expiryTime = expiryTime;
  }
  return userAuthLogindetails;
}

Map<String, dynamic> $UserAuthLogindetailsToJson(UserAuthLogindetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['token'] = entity.token;
  data['username'] = entity.username;
  data['login_id'] = entity.loginId;
  data['type'] = entity.type;
  data['status'] = entity.status;
  data['profileid'] = entity.profileid;
  data['token_expiry'] = entity.tokenExpiry;
  data['expiry_time'] = entity.expiryTime;
  return data;
}

extension UserAuthLogindetailsExtension on UserAuthLogindetails {
  UserAuthLogindetails copyWith({
    String? token,
    String? username,
    String? loginId,
    String? type,
    String? status,
    String? profileid,
    String? tokenExpiry,
    String? expiryTime,
  }) {
    return UserAuthLogindetails()
      ..token = token ?? this.token
      ..username = username ?? this.username
      ..loginId = loginId ?? this.loginId
      ..type = type ?? this.type
      ..status = status ?? this.status
      ..profileid = profileid ?? this.profileid
      ..tokenExpiry = tokenExpiry ?? this.tokenExpiry
      ..expiryTime = expiryTime ?? this.expiryTime;
  }
}