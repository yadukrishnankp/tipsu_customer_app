import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_followers_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetFollowersEntity {
	String? response;
	String? message;
	List<GetFollowersCountdetails>? countdetails;
	List<GetFollowersFollowerslist>? followerslist;

	GetFollowersEntity();

	factory GetFollowersEntity.fromJson(Map<String, dynamic> json) => $GetFollowersEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowersEntityToJson(this);

	GetFollowersEntity copyWith({String? response, String? message, List<GetFollowersCountdetails>? countdetails, List<GetFollowersFollowerslist>? followerslist}) {
		return GetFollowersEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..countdetails= countdetails ?? this.countdetails
			..followerslist= followerslist ?? this.followerslist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFollowersCountdetails {
	String? followerscount;
	String? followingcount;

	GetFollowersCountdetails();

	factory GetFollowersCountdetails.fromJson(Map<String, dynamic> json) => $GetFollowersCountdetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowersCountdetailsToJson(this);

	GetFollowersCountdetails copyWith({String? followerscount, String? followingcount}) {
		return GetFollowersCountdetails()
			..followerscount= followerscount ?? this.followerscount
			..followingcount= followingcount ?? this.followingcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFollowersFollowerslist {
	String? uid;
	String? uloginid;
	String? uname;
	String? uusername;
	String? uprofileurl;
	String? rname;
	String? rusername;
	String? rprofileurl;
	bool? following;

	GetFollowersFollowerslist();

	factory GetFollowersFollowerslist.fromJson(Map<String, dynamic> json) => $GetFollowersFollowerslistFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowersFollowerslistToJson(this);

	GetFollowersFollowerslist copyWith({String? uid, String? uloginid, String? uname, String? uusername, String? uprofileurl, String? rname, String? rusername, String? rprofileurl, bool? following}) {
		return GetFollowersFollowerslist()
			..uid= uid ?? this.uid
			..uloginid= uloginid ?? this.uloginid
			..uname= uname ?? this.uname
			..uusername= uusername ?? this.uusername
			..uprofileurl= uprofileurl ?? this.uprofileurl
			..rname= rname ?? this.rname
			..rusername= rusername ?? this.rusername
			..rprofileurl= rprofileurl ?? this.rprofileurl
			..following= following ?? this.following;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}