import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/chat_post_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class ChatPostEntity {
	String? response;
	String? message;
	List<ChatPostPostdetails>? postdetails;

	ChatPostEntity();

	factory ChatPostEntity.fromJson(Map<String, dynamic> json) => $ChatPostEntityFromJson(json);

	Map<String, dynamic> toJson() => $ChatPostEntityToJson(this);

	ChatPostEntity copyWith({String? response, String? message, List<ChatPostPostdetails>? postdetails}) {
		return ChatPostEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..postdetails= postdetails ?? this.postdetails;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class ChatPostPostdetails {
	int? id;
	String? rloginid;
	String? rid;
	String? userid;
	String? uloginid;
	String? videourl;
	String? generatedthumbnail;
	String? thumbnailurl;
	String? title;
	String? restaurantname;
	String? restaurantusername;
	String? restaurantprofileimage;
	String? name;
	String? username;
	String? profileurl;

	ChatPostPostdetails();

	factory ChatPostPostdetails.fromJson(Map<String, dynamic> json) => $ChatPostPostdetailsFromJson(json);

	Map<String, dynamic> toJson() => $ChatPostPostdetailsToJson(this);

	ChatPostPostdetails copyWith({int? id, String? rloginid, String? rid, String? userid, String? uloginid, String? videourl, String? generatedthumbnail, String? thumbnailurl, String? title, String? restaurantname, String? restaurantusername, String? restaurantprofileimage, String? name, String? username, String? profileurl}) {
		return ChatPostPostdetails()
			..id= id ?? this.id
			..rloginid= rloginid ?? this.rloginid
			..rid= rid ?? this.rid
			..userid= userid ?? this.userid
			..uloginid= uloginid ?? this.uloginid
			..videourl= videourl ?? this.videourl
			..generatedthumbnail= generatedthumbnail ?? this.generatedthumbnail
			..thumbnailurl= thumbnailurl ?? this.thumbnailurl
			..title= title ?? this.title
			..restaurantname= restaurantname ?? this.restaurantname
			..restaurantusername= restaurantusername ?? this.restaurantusername
			..restaurantprofileimage= restaurantprofileimage ?? this.restaurantprofileimage
			..name= name ?? this.name
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}