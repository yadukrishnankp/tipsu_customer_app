import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_post_home_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetPostHomeEntity {
	String? response;
	String? message;
	List<GetPostHomePostlist>? postlist;
	@JSONField(name: "total_pages")
	int? totalPages;
	dynamic previouspage;
	int? nextpage;

	GetPostHomeEntity();

	factory GetPostHomeEntity.fromJson(Map<String, dynamic> json) => $GetPostHomeEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetPostHomeEntityToJson(this);

	GetPostHomeEntity copyWith({String? response, String? message, List<GetPostHomePostlist>? postlist, int? totalPages, dynamic previouspage, int? nextpage}) {
		return GetPostHomeEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..postlist= postlist ?? this.postlist
			..totalPages= totalPages ?? this.totalPages
			..previouspage= previouspage ?? this.previouspage
			..nextpage= nextpage ?? this.nextpage;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetPostHomePostlist {
	int? id;
	String? videourl;
	String? thumbnailurl;
	String? generatedthumbnail;
	String? title;
	String? description;
	String? rid;
	String? rloginid;
	String? foodid;
	String? categoryid;
	String? userid;
	String? uloginid;
	String? status;
	String? reported;
	String? uplodedtime;
	String? uplodeddate;
	String? likescount;
	String? commentcount;
	String? viewerscount;
	String? hlsaspectratio;
	String? videoaspectratio;
	String? videowidth;
	String? videoheight;
	String? videosize;
	String? videofilter;
	String? long;
	String? lat;
	String? createddate;
	String? foodname;
	String? price;

	GetPostHomePostlist();

	factory GetPostHomePostlist.fromJson(Map<String, dynamic> json) => $GetPostHomePostlistFromJson(json);

	Map<String, dynamic> toJson() => $GetPostHomePostlistToJson(this);

	GetPostHomePostlist copyWith({int? id, String? videourl, String? thumbnailurl, String? generatedthumbnail, String? title, String? description, String? rid, String? rloginid, String? foodid, String? categoryid, String? userid, String? uloginid, String? status, String? reported, String? uplodedtime, String? uplodeddate, String? likescount, String? commentcount, String? viewerscount, String? hlsaspectratio, String? videoaspectratio, String? videowidth, String? videoheight, String? videosize, String? videofilter, String? long, String? lat, String? createddate, String? foodname, String? price}) {
		return GetPostHomePostlist()
			..id= id ?? this.id
			..videourl= videourl ?? this.videourl
			..thumbnailurl= thumbnailurl ?? this.thumbnailurl
			..generatedthumbnail= generatedthumbnail ?? this.generatedthumbnail
			..title= title ?? this.title
			..description= description ?? this.description
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..foodid= foodid ?? this.foodid
			..categoryid= categoryid ?? this.categoryid
			..userid= userid ?? this.userid
			..uloginid= uloginid ?? this.uloginid
			..status= status ?? this.status
			..reported= reported ?? this.reported
			..uplodedtime= uplodedtime ?? this.uplodedtime
			..uplodeddate= uplodeddate ?? this.uplodeddate
			..likescount= likescount ?? this.likescount
			..commentcount= commentcount ?? this.commentcount
			..viewerscount= viewerscount ?? this.viewerscount
			..hlsaspectratio= hlsaspectratio ?? this.hlsaspectratio
			..videoaspectratio= videoaspectratio ?? this.videoaspectratio
			..videowidth= videowidth ?? this.videowidth
			..videoheight= videoheight ?? this.videoheight
			..videosize= videosize ?? this.videosize
			..videofilter= videofilter ?? this.videofilter
			..long= long ?? this.long
			..lat= lat ?? this.lat
			..createddate= createddate ?? this.createddate
			..foodname= foodname ?? this.foodname
			..price= price ?? this.price;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}