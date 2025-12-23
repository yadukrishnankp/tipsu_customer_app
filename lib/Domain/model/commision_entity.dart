import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/commision_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class CommisionEntity {
	String? response;
	String? message;
	String? commisionper;
	String? gst;

	CommisionEntity();

	factory CommisionEntity.fromJson(Map<String, dynamic> json) => $CommisionEntityFromJson(json);

	Map<String, dynamic> toJson() => $CommisionEntityToJson(this);

	CommisionEntity copyWith({String? response, String? message, String? commisionper, String? gst}) {
		return CommisionEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..commisionper= commisionper ?? this.commisionper
			..gst= gst ?? this.gst;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}