import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/chat_post_entity.dart';

ChatPostEntity $ChatPostEntityFromJson(Map<String, dynamic> json) {
  final ChatPostEntity chatPostEntity = ChatPostEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    chatPostEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    chatPostEntity.message = message;
  }
  final List<ChatPostPostdetails>? postdetails = (json['postdetails'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<ChatPostPostdetails>(e) as ChatPostPostdetails)
      .toList();
  if (postdetails != null) {
    chatPostEntity.postdetails = postdetails;
  }
  return chatPostEntity;
}

Map<String, dynamic> $ChatPostEntityToJson(ChatPostEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['postdetails'] = entity.postdetails?.map((v) => v.toJson()).toList();
  return data;
}

extension ChatPostEntityExtension on ChatPostEntity {
  ChatPostEntity copyWith({
    String? response,
    String? message,
    List<ChatPostPostdetails>? postdetails,
  }) {
    return ChatPostEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..postdetails = postdetails ?? this.postdetails;
  }
}

ChatPostPostdetails $ChatPostPostdetailsFromJson(Map<String, dynamic> json) {
  final ChatPostPostdetails chatPostPostdetails = ChatPostPostdetails();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    chatPostPostdetails.id = id;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    chatPostPostdetails.rloginid = rloginid;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    chatPostPostdetails.rid = rid;
  }
  final String? userid = jsonConvert.convert<String>(json['userid']);
  if (userid != null) {
    chatPostPostdetails.userid = userid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    chatPostPostdetails.uloginid = uloginid;
  }
  final String? videourl = jsonConvert.convert<String>(json['videourl']);
  if (videourl != null) {
    chatPostPostdetails.videourl = videourl;
  }
  final String? generatedthumbnail = jsonConvert.convert<String>(
      json['generatedthumbnail']);
  if (generatedthumbnail != null) {
    chatPostPostdetails.generatedthumbnail = generatedthumbnail;
  }
  final String? thumbnailurl = jsonConvert.convert<String>(
      json['thumbnailurl']);
  if (thumbnailurl != null) {
    chatPostPostdetails.thumbnailurl = thumbnailurl;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    chatPostPostdetails.title = title;
  }
  final String? restaurantname = jsonConvert.convert<String>(
      json['restaurantname']);
  if (restaurantname != null) {
    chatPostPostdetails.restaurantname = restaurantname;
  }
  final String? restaurantusername = jsonConvert.convert<String>(
      json['restaurantusername']);
  if (restaurantusername != null) {
    chatPostPostdetails.restaurantusername = restaurantusername;
  }
  final String? restaurantprofileimage = jsonConvert.convert<String>(
      json['restaurantprofileimage']);
  if (restaurantprofileimage != null) {
    chatPostPostdetails.restaurantprofileimage = restaurantprofileimage;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    chatPostPostdetails.name = name;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    chatPostPostdetails.username = username;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    chatPostPostdetails.profileurl = profileurl;
  }
  return chatPostPostdetails;
}

Map<String, dynamic> $ChatPostPostdetailsToJson(ChatPostPostdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rloginid'] = entity.rloginid;
  data['rid'] = entity.rid;
  data['userid'] = entity.userid;
  data['uloginid'] = entity.uloginid;
  data['videourl'] = entity.videourl;
  data['generatedthumbnail'] = entity.generatedthumbnail;
  data['thumbnailurl'] = entity.thumbnailurl;
  data['title'] = entity.title;
  data['restaurantname'] = entity.restaurantname;
  data['restaurantusername'] = entity.restaurantusername;
  data['restaurantprofileimage'] = entity.restaurantprofileimage;
  data['name'] = entity.name;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  return data;
}

extension ChatPostPostdetailsExtension on ChatPostPostdetails {
  ChatPostPostdetails copyWith({
    int? id,
    String? rloginid,
    String? rid,
    String? userid,
    String? uloginid,
    String? videourl,
    String? generatedthumbnail,
    String? thumbnailurl,
    String? title,
    String? restaurantname,
    String? restaurantusername,
    String? restaurantprofileimage,
    String? name,
    String? username,
    String? profileurl,
  }) {
    return ChatPostPostdetails()
      ..id = id ?? this.id
      ..rloginid = rloginid ?? this.rloginid
      ..rid = rid ?? this.rid
      ..userid = userid ?? this.userid
      ..uloginid = uloginid ?? this.uloginid
      ..videourl = videourl ?? this.videourl
      ..generatedthumbnail = generatedthumbnail ?? this.generatedthumbnail
      ..thumbnailurl = thumbnailurl ?? this.thumbnailurl
      ..title = title ?? this.title
      ..restaurantname = restaurantname ?? this.restaurantname
      ..restaurantusername = restaurantusername ?? this.restaurantusername
      ..restaurantprofileimage = restaurantprofileimage ??
          this.restaurantprofileimage
      ..name = name ?? this.name
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl;
  }
}