import 'package:tipsu_user_app/generated/json/base/json_field.dart';
import 'package:tipsu_user_app/generated/json/get_notification_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class GetNotificationEntity {
	String? response;
	String? message;
	List<GetNotificationNotificationlist>? notificationlist;

	GetNotificationEntity();

	factory GetNotificationEntity.fromJson(Map<String, dynamic> json) => $GetNotificationEntityFromJson(json);

	Map<String, dynamic> toJson() => $GetNotificationEntityToJson(this);

	GetNotificationEntity copyWith({String? response, String? message, List<GetNotificationNotificationlist>? notificationlist}) {
		return GetNotificationEntity()
			..response= response ?? this.response
			..message= message ?? this.message
			..notificationlist= notificationlist ?? this.notificationlist;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class GetNotificationNotificationlist {
	int? id;
	String? sid;
	String? sloginid;
	String? reid;
	String? reloginid;
	String? header;
	String? message;
	String? read;
	String? type;
	String? towho;
	String? date;
	String? time;
	String? status;
	String? uid;
	String? uloginid;
	String? rid;
	String? rloginid;
	String? postid;
	String? orderid;
	String? referenceid;
	String? createddate;
	String? sendername;
	String? senderimageurl;

	GetNotificationNotificationlist();

	factory GetNotificationNotificationlist.fromJson(Map<String, dynamic> json) => $GetNotificationNotificationlistFromJson(json);

	Map<String, dynamic> toJson() => $GetNotificationNotificationlistToJson(this);

	GetNotificationNotificationlist copyWith({int? id, String? sid, String? sloginid, String? reid, String? reloginid, String? header, String? message, String? read, String? type, String? towho, String? date, String? time, String? status, String? uid, String? uloginid, String? rid, String? rloginid, String? postid, String? orderid, String? referenceid, String? createddate, String? sendername, String? senderimageurl}) {
		return GetNotificationNotificationlist()
			..id= id ?? this.id
			..sid= sid ?? this.sid
			..sloginid= sloginid ?? this.sloginid
			..reid= reid ?? this.reid
			..reloginid= reloginid ?? this.reloginid
			..header= header ?? this.header
			..message= message ?? this.message
			..read= read ?? this.read
			..type= type ?? this.type
			..towho= towho ?? this.towho
			..date= date ?? this.date
			..time= time ?? this.time
			..status= status ?? this.status
			..uid= uid ?? this.uid
			..uloginid= uloginid ?? this.uloginid
			..rid= rid ?? this.rid
			..rloginid= rloginid ?? this.rloginid
			..postid= postid ?? this.postid
			..orderid= orderid ?? this.orderid
			..referenceid= referenceid ?? this.referenceid
			..createddate= createddate ?? this.createddate
			..sendername= sendername ?? this.sendername
			..senderimageurl= senderimageurl ?? this.senderimageurl;
	}

	@override
	String toString() {
		return jsonEncode(this);
	}
}