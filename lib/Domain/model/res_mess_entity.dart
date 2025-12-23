import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/res_mess_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class ResMessEntity {
	String? response;
	String? message;

	ResMessEntity();

	factory ResMessEntity.fromJson(Map<String, dynamic> json) => $ResMessEntityFromJson(json);

	Map<String, dynamic> toJson() => $ResMessEntityToJson(this);

	ResMessEntity copyWith({String? response, String? message}) {
		return ResMessEntity()
			..response= response ?? this.response
			..message= message ?? this.message;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}