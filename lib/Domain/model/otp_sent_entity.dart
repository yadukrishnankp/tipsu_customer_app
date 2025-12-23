import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/otp_sent_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class OtpSentEntity {
	String? response;
	String? key;
	String? message;

	OtpSentEntity();

	factory OtpSentEntity.fromJson(Map<String, dynamic> json) => $OtpSentEntityFromJson(json);

	Map<String, dynamic> toJson() => $OtpSentEntityToJson(this);

	OtpSentEntity copyWith({String? response, String? key,String? message}) {
		return OtpSentEntity()
			..response= response ?? this.response
			..key= key ?? this.key
		..message= message ?? this.response;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}