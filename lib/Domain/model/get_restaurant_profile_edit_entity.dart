import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_restaurant_profile_edit_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetRestaurantProfileEditEntity {
	String? response;
	String? message;
	List<GetRestaurantProfileEditProfiledetails>? profiledetails;

	GetRestaurantProfileEditEntity();

	factory GetRestaurantProfileEditEntity.fromJson(Map<String, dynamic> json) => $GetRestaurantProfileEditEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantProfileEditEntityToJson(this);

	GetRestaurantProfileEditEntity copyWith({String? response, String? message, List<GetRestaurantProfileEditProfiledetails>? profiledetails}) {
		return GetRestaurantProfileEditEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..profiledetails= profiledetails ?? this.profiledetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetRestaurantProfileEditProfiledetails {
	String? username;
	String? bio;
	String? website;
	@JSONField(name: "profile_contactno")
	String? profileContactno;
	String? profileurl;
	String? profilename;

	GetRestaurantProfileEditProfiledetails();

	factory GetRestaurantProfileEditProfiledetails.fromJson(Map<String, dynamic> json) => $GetRestaurantProfileEditProfiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantProfileEditProfiledetailsToJson(this);

	GetRestaurantProfileEditProfiledetails copyWith({String? username, String? bio, String? website, String? profileContactno, String? profileurl, String? profilename}) {
		return GetRestaurantProfileEditProfiledetails()
			..username= username ?? this.username
			..bio= bio ?? this.bio
			..website= website ?? this.website
			..profileContactno= profileContactno ?? this.profileContactno
			..profileurl= profileurl ?? this.profileurl
			..profilename= profilename ?? this.profilename;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}