import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_following_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetFollowingEntity {
	String? response;
	String? message;
	List<GetFollowingCountdetails>? countdetails;
	List<GetFollowingFollowinglist>? followinglist;

	GetFollowingEntity();

	factory GetFollowingEntity.fromJson(Map<String, dynamic> json) => $GetFollowingEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowingEntityToJson(this);

	GetFollowingEntity copyWith({String? response, String? message, List<GetFollowingCountdetails>? countdetails, List<GetFollowingFollowinglist>? followinglist}) {
		return GetFollowingEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..countdetails= countdetails ?? this.countdetails
			..followinglist= followinglist ?? this.followinglist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFollowingCountdetails {
	String? followerscount;
	String? followingcount;

	GetFollowingCountdetails();

	factory GetFollowingCountdetails.fromJson(Map<String, dynamic> json) => $GetFollowingCountdetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowingCountdetailsToJson(this);

	GetFollowingCountdetails copyWith({String? followerscount, String? followingcount}) {
		return GetFollowingCountdetails()
			..followerscount= followerscount ?? this.followerscount
			..followingcount= followingcount ?? this.followingcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetFollowingFollowinglist {
	String? uid;
	String? uloginid;
	dynamic uname;
	dynamic uusername;
	dynamic uprofileurl;
	String? rname;
	String? rusername;
	String? rprofileurl;
	bool? following;

	GetFollowingFollowinglist();

	factory GetFollowingFollowinglist.fromJson(Map<String, dynamic> json) => $GetFollowingFollowinglistFromJson(json);

	Map<String, dynamic> toJson() => $GetFollowingFollowinglistToJson(this);

	GetFollowingFollowinglist copyWith({String? uid, String? uloginid, dynamic uname, dynamic uusername, dynamic uprofileurl, String? rname, String? rusername, String? rprofileurl, bool? following}) {
		return GetFollowingFollowinglist()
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