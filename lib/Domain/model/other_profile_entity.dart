import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/other_profile_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class OtherProfileEntity {
	String? response;
	String? message;
	List<OtherProfileUserprofiledetails>? userprofiledetails;
	List<OtherProfileRestprofiledetails>? restprofiledetails;
	List<OtherProfilePostcount>? postcount;
	@JSONField(name: "Following")
	bool? following;

	OtherProfileEntity();

	factory OtherProfileEntity.fromJson(Map<String, dynamic> json) => $OtherProfileEntityFromJson(json);

	Map<String, dynamic> toJson() => $OtherProfileEntityToJson(this);

	OtherProfileEntity copyWith({String? response, List<OtherProfileUserprofiledetails>? userprofiledetails, List<OtherProfileRestprofiledetails>? restprofiledetails, List<OtherProfilePostcount>? postcount, bool? following}) {
		return OtherProfileEntity()
			..response= response ?? this.response
			..response= response ?? this.response
			..userprofiledetails= userprofiledetails ?? this.userprofiledetails
			..restprofiledetails= restprofiledetails ?? this.restprofiledetails
			..postcount= postcount ?? this.postcount
			..following= following ?? this.following;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OtherProfileUserprofiledetails {
	int? id;
	@JSONField(name: "login_id")
	String? loginId;
	String? name;
	String? bio;
	String? username;
	dynamic profileurl;
	String? followingcount;
	String? followerscount;

	OtherProfileUserprofiledetails();

	factory OtherProfileUserprofiledetails.fromJson(Map<String, dynamic> json) => $OtherProfileUserprofiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $OtherProfileUserprofiledetailsToJson(this);

	OtherProfileUserprofiledetails copyWith({int? id, String? loginId, String? name, String? bio, String? username, dynamic profileurl, String? followingcount, String? followerscount}) {
		return OtherProfileUserprofiledetails()
			..id= id ?? this.id
			..loginId= loginId ?? this.loginId
			..name= name ?? this.name
			..bio= bio ?? this.bio
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl
			..followingcount= followingcount ?? this.followingcount
			..followerscount= followerscount ?? this.followerscount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OtherProfileRestprofiledetails {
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
	@JSONField(name: "rlogin_id")
	String? rloginId;
	String? rid;
	String? followerscount;
	String? followingcount;

	OtherProfileRestprofiledetails();

	factory OtherProfileRestprofiledetails.fromJson(Map<String, dynamic> json) => $OtherProfileRestprofiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $OtherProfileRestprofiledetailsToJson(this);

	OtherProfileRestprofiledetails copyWith({String? profilename, String? website, String? profileContactno, String? bio, String? username, String? profileurl, String? ploginId, int? id, String? rloginId, String? rid, String? followerscount, String? followingcount}) {
		return OtherProfileRestprofiledetails()
			..profilename= profilename ?? this.profilename
			..website= website ?? this.website
			..profileContactno= profileContactno ?? this.profileContactno
			..bio= bio ?? this.bio
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl
			..ploginId= ploginId ?? this.ploginId
			..id= id ?? this.id
			..rloginId= rloginId ?? this.rloginId
			..rid= rid ?? this.rid
			..followerscount= followerscount ?? this.followerscount
			..followingcount= followingcount ?? this.followingcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class OtherProfilePostcount {
	int? postcount;

	OtherProfilePostcount();

	factory OtherProfilePostcount.fromJson(Map<String, dynamic> json) => $OtherProfilePostcountFromJson(json);

	Map<String, dynamic> toJson() => $OtherProfilePostcountToJson(this);

	OtherProfilePostcount copyWith({int? postcount}) {
		return OtherProfilePostcount()
			..postcount= postcount ?? this.postcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}