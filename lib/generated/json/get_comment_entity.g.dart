import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_comment_entity.dart';

GetCommentEntity $GetCommentEntityFromJson(Map<String, dynamic> json) {
  final GetCommentEntity getCommentEntity = GetCommentEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getCommentEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getCommentEntity.message = message;
  }
  final List<GetCommentCommentlist>? commentlist = (json['commentlist'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<GetCommentCommentlist>(e) as GetCommentCommentlist)
      .toList();
  if (commentlist != null) {
    getCommentEntity.commentlist = commentlist;
  }
  return getCommentEntity;
}

Map<String, dynamic> $GetCommentEntityToJson(GetCommentEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['commentlist'] = entity.commentlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetCommentEntityExtension on GetCommentEntity {
  GetCommentEntity copyWith({
    String? response,
    String? message,
    List<GetCommentCommentlist>? commentlist,
  }) {
    return GetCommentEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..commentlist = commentlist ?? this.commentlist;
  }
}

GetCommentCommentlist $GetCommentCommentlistFromJson(
    Map<String, dynamic> json) {
  final GetCommentCommentlist getCommentCommentlist = GetCommentCommentlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getCommentCommentlist.id = id;
  }
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getCommentCommentlist.uid = uid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getCommentCommentlist.uloginid = uloginid;
  }
  final String? comment = jsonConvert.convert<String>(json['comment']);
  if (comment != null) {
    getCommentCommentlist.comment = comment;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    getCommentCommentlist.date = date;
  }
  final String? time = jsonConvert.convert<String>(json['time']);
  if (time != null) {
    getCommentCommentlist.time = time;
  }
  final dynamic name = json['name'];
  if (name != null) {
    getCommentCommentlist.name = name;
  }
  final dynamic username = json['username'];
  if (username != null) {
    getCommentCommentlist.username = username;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    getCommentCommentlist.profileurl = profileurl;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getCommentCommentlist.profilename = profilename;
  }
  final String? restusername = jsonConvert.convert<String>(
      json['restusername']);
  if (restusername != null) {
    getCommentCommentlist.restusername = restusername;
  }
  final String? restprofileurl = jsonConvert.convert<String>(
      json['restprofileurl']);
  if (restprofileurl != null) {
    getCommentCommentlist.restprofileurl = restprofileurl;
  }
  return getCommentCommentlist;
}

Map<String, dynamic> $GetCommentCommentlistToJson(
    GetCommentCommentlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['uid'] = entity.uid;
  data['uloginid'] = entity.uloginid;
  data['comment'] = entity.comment;
  data['date'] = entity.date;
  data['time'] = entity.time;
  data['name'] = entity.name;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  data['profilename'] = entity.profilename;
  data['restusername'] = entity.restusername;
  data['restprofileurl'] = entity.restprofileurl;
  return data;
}

extension GetCommentCommentlistExtension on GetCommentCommentlist {
  GetCommentCommentlist copyWith({
    int? id,
    String? uid,
    String? uloginid,
    String? comment,
    String? date,
    String? time,
    dynamic name,
    dynamic username,
    dynamic profileurl,
    String? profilename,
    String? restusername,
    String? restprofileurl,
  }) {
    return GetCommentCommentlist()
      ..id = id ?? this.id
      ..uid = uid ?? this.uid
      ..uloginid = uloginid ?? this.uloginid
      ..comment = comment ?? this.comment
      ..date = date ?? this.date
      ..time = time ?? this.time
      ..name = name ?? this.name
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl
      ..profilename = profilename ?? this.profilename
      ..restusername = restusername ?? this.restusername
      ..restprofileurl = restprofileurl ?? this.restprofileurl;
  }
}