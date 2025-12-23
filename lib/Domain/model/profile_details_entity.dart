import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/profile_details_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class ProfileDetailsEntity {
	String? response;
	String? message;
	List<ProfileDetailsProfiledetails>? profiledetails;

	ProfileDetailsEntity();

	factory ProfileDetailsEntity.fromJson(Map<String, dynamic> json) => $ProfileDetailsEntityFromJson(json);

	Map<String, dynamic> toJson() => $ProfileDetailsEntityToJson(this);

	ProfileDetailsEntity copyWith({String? response, String? message, List<ProfileDetailsProfiledetails>? profiledetails}) {
		return ProfileDetailsEntity()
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
class ProfileDetailsProfiledetails {
	String? name;
	String? gender;
	String? dob;
	String? phone;
	String? email;
	String? bio;
	String? username;
	String? profileurl;

	ProfileDetailsProfiledetails();

	factory ProfileDetailsProfiledetails.fromJson(Map<String, dynamic> json) => $ProfileDetailsProfiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $ProfileDetailsProfiledetailsToJson(this);

	ProfileDetailsProfiledetails copyWith({String? name, String? gender, String? dob, String? phone, String? email, String? bio, String? username, String? profileurl}) {
		return ProfileDetailsProfiledetails()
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