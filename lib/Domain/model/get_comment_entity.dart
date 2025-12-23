import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_comment_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetCommentEntity {
	String? response;
	String? message;
	List<GetCommentCommentlist>? commentlist;

	GetCommentEntity();

	factory GetCommentEntity.fromJson(Map<String, dynamic> json) => $GetCommentEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetCommentEntityToJson(this);

	GetCommentEntity copyWith({String? response, String? message, List<GetCommentCommentlist>? commentlist}) {
		return GetCommentEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..commentlist= commentlist ?? this.commentlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetCommentCommentlist {
	int? id;
	String? uid;
	String? uloginid;
	String? comment;
	String? date;
	String? time;
	dynamic name;
	dynamic username;
	dynamic profileurl;
	String? profilename;
	String? restusername;
	String? restprofileurl;

	GetCommentCommentlist();

	factory GetCommentCommentlist.fromJson(Map<String, dynamic> json) => $GetCommentCommentlistFromJson(json);

	Map<String, dynamic> toJson() => $GetCommentCommentlistToJson(this);

	GetCommentCommentlist copyWith({int? id, String? uid, String? uloginid, String? comment, String? date, String? time, dynamic name, dynamic username, dynamic profileurl, String? profilename, String? restusername, String? restprofileurl}) {
		return GetCommentCommentlist()
			..id= id ?? this.id
			..uid= uid ?? this.uid
			..uloginid= uloginid ?? this.uloginid
			..comment= comment ?? this.comment
			..date= date ?? this.date
			..time= time ?? this.time
			..name= name ?? this.name
			..username= username ?? this.username
			..profileurl= profileurl ?? this.profileurl
			..profilename= profilename ?? this.profilename
			..restusername= restusername ?? this.restusername
			..restprofileurl= restprofileurl ?? this.restprofileurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}