import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/registration_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class RegistrationEntity {
	String? response;
	String? message;

	RegistrationEntity();

	factory RegistrationEntity.fromJson(Map<String, dynamic> json) => $RegistrationEntityFromJson(json);

	Map<String, dynamic> toJson() => $RegistrationEntityToJson(this);

	RegistrationEntity copyWith({String? response, String? message}) {
		return RegistrationEntity()
			..response= response ?? this.response
			..message= message ?? this.message;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}