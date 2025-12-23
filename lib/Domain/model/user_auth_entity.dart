import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/user_auth_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class UserAuthEntity {
	String? response;
	String? message;
	UserAuthLogindetails? logindetails;
	UserAuthEntity();

	factory UserAuthEntity.fromJson(Map<String, dynamic> json) => $UserAuthEntityFromJson(json);

	Map<String, dynamic> toJson() => $UserAuthEntityToJson(this);

	UserAuthEntity copyWith({String? response, UserAuthLogindetails? logindetails}) {
		return UserAuthEntity()
			..response= response ?? this.response
			..response= message ?? this.message
			..logindetails= logindetails ?? this.logindetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserAuthLogindetails {
	String? token;
	String? username;
	@JSONField(name: "login_id")
	String? loginId;
	String? type;
	String? status;
	String? profileid;
	@JSONField(name: "token_expiry")
	String? tokenExpiry;
	@JSONField(name: "expiry_time")
	String? expiryTime;

	UserAuthLogindetails();

	factory UserAuthLogindetails.fromJson(Map<String, dynamic> json) => $UserAuthLogindetailsFromJson(json);

	Map<String, dynamic> toJson() => $UserAuthLogindetailsToJson(this);

	UserAuthLogindetails copyWith({String? token, String? username, String? loginId, String? type, String? status, String? profileid, String? tokenExpiry, String? expiryTime}) {
		return UserAuthLogindetails()
			..token= token ?? this.token
			..username= username ?? this.username
			..loginId= loginId ?? this.loginId
			..type= type ?? this.type
			..status= status ?? this.status
			..profileid= profileid ?? this.profileid
			..tokenExpiry= tokenExpiry ?? this.tokenExpiry
			..expiryTime= expiryTime ?? this.expiryTime;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}