import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/user_profile_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class UserProfileEntity {
	String? response;
	String? message;
	List<UserProfileSelfprofiledetails>? selfprofiledetails;

	UserProfileEntity();

	factory UserProfileEntity.fromJson(Map<String, dynamic> json) => $UserProfileEntityFromJson(json);

	Map<String, dynamic> toJson() => $UserProfileEntityToJson(this);

	UserProfileEntity copyWith({String? response, String? message, List<UserProfileSelfprofiledetails>? selfprofiledetails}) {
		return UserProfileEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..selfprofiledetails= selfprofiledetails ?? this.selfprofiledetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserProfileSelfprofiledetails {
	int? id;
	@JSONField(name: "login_id")
	String? loginId;
	String? name;
	String? bio;
	String? username;
	dynamic profileurl;
	String? followingcount;
	String? followerscount;
	int? postcount;

	UserProfileSelfprofiledetails();

	factory UserProfileSelfprofiledetails.fromJson(Map<String, dynamic> json) => $UserProfileSelfprofiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $UserProfileSelfprofiledetailsToJson(this);

	UserProfileSelfprofiledetails copyWith({int? id, String? loginId, String? name, String? bio, String? username, dynamic profileurl, String? followingcount, String? followerscount, int? postcount}) {
		return UserProfileSelfprofiledetails()
			..id= id ?? this.id
			..loginId= loginId ?? this.loginId
			..name= name ?? this.name
			..bio= bio ?? this.bio
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl
			..followingcount= followingcount ?? this.followingcount
			..followerscount= followerscount ?? this.followerscount
			..postcount= postcount ?? this.postcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}