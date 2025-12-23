import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_restaurant_profile_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetRestaurantProfileEntity {
	String? response;
	String? message;
	List<GetRestaurantProfileSelfprofiledetails>? selfprofiledetails;
	List<GetRestaurantProfilePostcount>? postcount;

	GetRestaurantProfileEntity();

	factory GetRestaurantProfileEntity.fromJson(Map<String, dynamic> json) => $GetRestaurantProfileEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantProfileEntityToJson(this);

	GetRestaurantProfileEntity copyWith({String? response, String? message, List<GetRestaurantProfileSelfprofiledetails>? selfprofiledetails, List<GetRestaurantProfilePostcount>? postcount}) {
		return GetRestaurantProfileEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..selfprofiledetails= selfprofiledetails ?? this.selfprofiledetails
			..postcount= postcount ?? this.postcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetRestaurantProfileSelfprofiledetails {
	String? username;
	String? bio;
	String? website;
	@JSONField(name: "profile_contactno")
	String? profileContactno;
	String? profileurl;
	String? profilename;
	String? followerscount;
	String? followingcount;

	GetRestaurantProfileSelfprofiledetails();

	factory GetRestaurantProfileSelfprofiledetails.fromJson(Map<String, dynamic> json) => $GetRestaurantProfileSelfprofiledetailsFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantProfileSelfprofiledetailsToJson(this);

	GetRestaurantProfileSelfprofiledetails copyWith({String? username, String? bio, String? website, String? profileContactno, String? profileurl, String? profilename, String? followerscount, String? followingcount}) {
		return GetRestaurantProfileSelfprofiledetails()
			..username= username ?? this.username
			..bio= bio ?? this.bio
			..website= website ?? this.website
			..profileContactno= profileContactno ?? this.profileContactno
			..profileurl= profileurl ?? this.profileurl
			..profilename= profilename ?? this.profilename
			..followerscount= followerscount ?? this.followerscount
			..followingcount= followingcount ?? this.followingcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetRestaurantProfilePostcount {
	int? postcount;

	GetRestaurantProfilePostcount();

	factory GetRestaurantProfilePostcount.fromJson(Map<String, dynamic> json) => $GetRestaurantProfilePostcountFromJson(json);

	Map<String, dynamic> toJson() => $GetRestaurantProfilePostcountToJson(this);

	GetRestaurantProfilePostcount copyWith({int? postcount}) {
		return GetRestaurantProfilePostcount()
			..postcount= postcount ?? this.postcount;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}