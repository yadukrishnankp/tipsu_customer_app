import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_notification_entity.dart';

GetNotificationEntity $GetNotificationEntityFromJson(
    Map<String, dynamic> json) {
  final GetNotificationEntity getNotificationEntity = GetNotificationEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getNotificationEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getNotificationEntity.message = message;
  }
  final List<
      GetNotificationNotificationlist>? notificationlist = (json['notificationlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetNotificationNotificationlist>(
          e) as GetNotificationNotificationlist).toList();
  if (notificationlist != null) {
    getNotificationEntity.notificationlist = notificationlist;
  }
  return getNotificationEntity;
}

Map<String, dynamic> $GetNotificationEntityToJson(
    GetNotificationEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['notificationlist'] =
      entity.notificationlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetNotificationEntityExtension on GetNotificationEntity {
  GetNotificationEntity copyWith({
    String? response,
    String? message,
    List<GetNotificationNotificationlist>? notificationlist,
  }) {
    return GetNotificationEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..notificationlist = notificationlist ?? this.notificationlist;
  }
}

GetNotificationNotificationlist $GetNotificationNotificationlistFromJson(
    Map<String, dynamic> json) {
  final GetNotificationNotificationlist getNotificationNotificationlist = GetNotificationNotificationlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getNotificationNotificationlist.id = id;
  }
  final String? sid = jsonConvert.convert<String>(json['sid']);
  if (sid != null) {
    getNotificationNotificationlist.sid = sid;
  }
  final String? sloginid = jsonConvert.convert<String>(json['sloginid']);
  if (sloginid != null) {
    getNotificationNotificationlist.sloginid = sloginid;
  }
  final String? reid = jsonConvert.convert<String>(json['reid']);
  if (reid != null) {
    getNotificationNotificationlist.reid = reid;
  }
  final String? reloginid = jsonConvert.convert<String>(json['reloginid']);
  if (reloginid != null) {
    getNotificationNotificationlist.reloginid = reloginid;
  }
  final String? header = jsonConvert.convert<String>(json['header']);
  if (header != null) {
    getNotificationNotificationlist.header = header;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getNotificationNotificationlist.message = message;
  }
  final String? read = jsonConvert.convert<String>(json['read']);
  if (read != null) {
    getNotificationNotificationlist.read = read;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getNotificationNotificationlist.type = type;
  }
  final String? towho = jsonConvert.convert<String>(json['towho']);
  if (towho != null) {
    getNotificationNotificationlist.towho = towho;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    getNotificationNotificationlist.date = date;
  }
  final String? time = jsonConvert.convert<String>(json['time']);
  if (time != null) {
    getNotificationNotificationlist.time = time;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getNotificationNotificationlist.status = status;
  }
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getNotificationNotificationlist.uid = uid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getNotificationNotificationlist.uloginid = uloginid;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getNotificationNotificationlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getNotificationNotificationlist.rloginid = rloginid;
  }
  final String? postid = jsonConvert.convert<String>(json['postid']);
  if (postid != null) {
    getNotificationNotificationlist.postid = postid;
  }
  final String? orderid = jsonConvert.convert<String>(json['orderid']);
  if (orderid != null) {
    getNotificationNotificationlist.orderid = orderid;
  }
  final String? referenceid = jsonConvert.convert<String>(json['referenceid']);
  if (referenceid != null) {
    getNotificationNotificationlist.referenceid = referenceid;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getNotificationNotificationlist.createddate = createddate;
  }
  final String? sendername = jsonConvert.convert<String>(json['sendername']);
  if (sendername != null) {
    getNotificationNotificationlist.sendername = sendername;
  }
  final String? senderimageurl = jsonConvert.convert<String>(
      json['senderimageurl']);
  if (senderimageurl != null) {
    getNotificationNotificationlist.senderimageurl = senderimageurl;
  }
  return getNotificationNotificationlist;
}

Map<String, dynamic> $GetNotificationNotificationlistToJson(
    GetNotificationNotificationlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['sid'] = entity.sid;
  data['sloginid'] = entity.sloginid;
  data['reid'] = entity.reid;
  data['reloginid'] = entity.reloginid;
  data['header'] = entity.header;
  data['message'] = entity.message;
  data['read'] = entity.read;
  data['type'] = entity.type;
  data['towho'] = entity.towho;
  data['date'] = entity.date;
  data['time'] = entity.time;
  data['status'] = entity.status;
  data['uid'] = entity.uid;
  data['uloginid'] = entity.uloginid;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['postid'] = entity.postid;
  data['orderid'] = entity.orderid;
  data['referenceid'] = entity.referenceid;
  data['createddate'] = entity.createddate;
  data['sendername'] = entity.sendername;
  data['senderimageurl'] = entity.senderimageurl;
  return data;
}

extension GetNotificationNotificationlistExtension on GetNotificationNotificationlist {
  GetNotificationNotificationlist copyWith({
    int? id,
    String? sid,
    String? sloginid,
    String? reid,
    String? reloginid,
    String? header,
    String? message,
    String? read,
    String? type,
    String? towho,
    String? date,
    String? time,
    String? status,
    String? uid,
    String? uloginid,
    String? rid,
    String? rloginid,
    String? postid,
    String? orderid,
    String? referenceid,
    String? createddate,
    String? sendername,
    String? senderimageurl,
  }) {
    return GetNotificationNotificationlist()
      ..id = id ?? this.id
      ..sid = sid ?? this.sid
      ..sloginid = sloginid ?? this.sloginid
      ..reid = reid ?? this.reid
      ..reloginid = reloginid ?? this.reloginid
      ..header = header ?? this.header
      ..message = message ?? this.message
      ..read = read ?? this.read
      ..type = type ?? this.type
      ..towho = towho ?? this.towho
      ..date = date ?? this.date
      ..time = time ?? this.time
      ..status = status ?? this.status
      ..uid = uid ?? this.uid
      ..uloginid = uloginid ?? this.uloginid
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..postid = postid ?? this.postid
      ..orderid = orderid ?? this.orderid
      ..referenceid = referenceid ?? this.referenceid
      ..createddate = createddate ?? this.createddate
      ..sendername = sendername ?? this.sendername
      ..senderimageurl = senderimageurl ?? this.senderimageurl;
  }
}