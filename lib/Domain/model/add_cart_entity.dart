import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/add_cart_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class AddCartEntity {
	String? response;
	String? message;
	int? cartid;

	AddCartEntity();

	factory AddCartEntity.fromJson(Map<String, dynamic> json) => $AddCartEntityFromJson(json);

	Map<String, dynamic> toJson() => $AddCartEntityToJson(this);

	AddCartEntity copyWith({String? response, String? message, int? cartid}) {
		return AddCartEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..cartid= cartid ?? this.cartid;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}