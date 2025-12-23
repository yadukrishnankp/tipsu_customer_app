import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/verify_otp_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class VerifyOtpEntity {
	String? response;
	String? message;

	VerifyOtpEntity();

	factory VerifyOtpEntity.fromJson(Map<String, dynamic> json) => $VerifyOtpEntityFromJson(json);

	Map<String, dynamic> toJson() => $VerifyOtpEntityToJson(this);

	VerifyOtpEntity copyWith({String? response, String? message}) {
		return VerifyOtpEntity()
			..response= response ?? this.response
			..message= message ?? this.message;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}