import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/user_profile_details_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class UserProfileDetailsEntity {
	String? response;
	String? message;
	List<UserProfileDetailsUserdetails>? userdetails;
	List<UserProfileDetailsRestaurantdetails>? restaurantdetails;

	UserProfileDetailsEntity();

	factory UserProfileDetailsEntity.fromJson(Map<String, dynamic> json) => $UserProfileDetailsEntityFromJson(json);

	Map<String, dynamic> toJson() => $UserProfileDetailsEntityToJson(this);

	UserProfileDetailsEntity copyWith({String? response, String? message, List<UserProfileDetailsUserdetails>? userdetails, List<UserProfileDetailsRestaurantdetails>? restaurantdetails}) {
		return UserProfileDetailsEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..userdetails= userdetails ?? this.userdetails
			..restaurantdetails= restaurantdetails ?? this.restaurantdetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserProfileDetailsUserdetails {
	int? id;
	@JSONField(name: "login_id")
	String? loginId;
	String? name;
	String? gender;
	String? dob;
	String? phone;
	String? email;
	String? bio;
	String? username;
	String? profileurl;

	UserProfileDetailsUserdetails();

	factory UserProfileDetailsUserdetails.fromJson(Map<String, dynamic> json) => $UserProfileDetailsUserdetailsFromJson(json);

	Map<String, dynamic> toJson() => $UserProfileDetailsUserdetailsToJson(this);

	UserProfileDetailsUserdetails copyWith({int? id, String? loginId, String? name, String? gender, String? dob, String? phone, String? email, String? bio, String? username, String? profileurl}) {
		return UserProfileDetailsUserdetails()
			..id= id ?? this.id
			..loginId= loginId ?? this.loginId
			..name= name ?? this.name
			..gender= gender ?? this.gender
			..dob= dob ?? this.dob
			..phone= phone ?? this.phone
			..email= email ?? this.email
			..bio= bio ?? this.bio
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserProfileDetailsRestaurantdetails {
	String? profilename;
	String? website;
	@JSONField(name: "profile_contactno")
	String? profileContactno;
	String? bio;
	String? username;
	String? profileurl;
	@JSONField(name: "plogin_id")
	String? ploginId;
	int? id;

	UserProfileDetailsRestaurantdetails();

	factory UserProfileDetailsRestaurantdetails.fromJson(Map<String, dynamic> json) => $UserProfileDetailsRestaurantdetailsFromJson(json);

	Map<String, dynamic> toJson() => $UserProfileDetailsRestaurantdetailsToJson(this);

	UserProfileDetailsRestaurantdetails copyWith({String? profilename, String? website, String? profileContactno, String? bio, String? username, String? profileurl, String? ploginId, int? id}) {
		return UserProfileDetailsRestaurantdetails()
			..profilename= profilename ?? this.profilename
			..website= website ?? this.website
			..profileContactno= profileContactno ?? this.profileContactno
			..bio= bio ?? this.bio
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl
			..ploginId= ploginId ?? this.ploginId
			..id= id ?? this.id;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}