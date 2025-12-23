import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_followers_entity.dart';

GetFollowersEntity $GetFollowersEntityFromJson(Map<String, dynamic> json) {
  final GetFollowersEntity getFollowersEntity = GetFollowersEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getFollowersEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getFollowersEntity.message = message;
  }
  final List<
      GetFollowersCountdetails>? countdetails = (json['countdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFollowersCountdetails>(
          e) as GetFollowersCountdetails).toList();
  if (countdetails != null) {
    getFollowersEntity.countdetails = countdetails;
  }
  final List<
      GetFollowersFollowerslist>? followerslist = (json['followerslist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFollowersFollowerslist>(
          e) as GetFollowersFollowerslist).toList();
  if (followerslist != null) {
    getFollowersEntity.followerslist = followerslist;
  }
  return getFollowersEntity;
}

Map<String, dynamic> $GetFollowersEntityToJson(GetFollowersEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['countdetails'] = entity.countdetails?.map((v) => v.toJson()).toList();
  data['followerslist'] = entity.followerslist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetFollowersEntityExtension on GetFollowersEntity {
  GetFollowersEntity copyWith({
    String? response,
    String? message,
    List<GetFollowersCountdetails>? countdetails,
    List<GetFollowersFollowerslist>? followerslist,
  }) {
    return GetFollowersEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..countdetails = countdetails ?? this.countdetails
      ..followerslist = followerslist ?? this.followerslist;
  }
}

GetFollowersCountdetails $GetFollowersCountdetailsFromJson(
    Map<String, dynamic> json) {
  final GetFollowersCountdetails getFollowersCountdetails = GetFollowersCountdetails();
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    getFollowersCountdetails.followerscount = followerscount;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    getFollowersCountdetails.followingcount = followingcount;
  }
  return getFollowersCountdetails;
}

Map<String, dynamic> $GetFollowersCountdetailsToJson(
    GetFollowersCountdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['followerscount'] = entity.followerscount;
  data['followingcount'] = entity.followingcount;
  return data;
}

extension GetFollowersCountdetailsExtension on GetFollowersCountdetails {
  GetFollowersCountdetails copyWith({
    String? followerscount,
    String? followingcount,
  }) {
    return GetFollowersCountdetails()
      ..followerscount = followerscount ?? this.followerscount
      ..followingcount = followingcount ?? this.followingcount;
  }
}

GetFollowersFollowerslist $GetFollowersFollowerslistFromJson(
    Map<String, dynamic> json) {
  final GetFollowersFollowerslist getFollowersFollowerslist = GetFollowersFollowerslist();
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getFollowersFollowerslist.uid = uid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getFollowersFollowerslist.uloginid = uloginid;
  }
  final String? uname = jsonConvert.convert<String>(json['uname']);
  if (uname != null) {
    getFollowersFollowerslist.uname = uname;
  }
  final String? uusername = jsonConvert.convert<String>(json['uusername']);
  if (uusername != null) {
    getFollowersFollowerslist.uusername = uusername;
  }
  final String? uprofileurl = jsonConvert.convert<String>(json['uprofileurl']);
  if (uprofileurl != null) {
    getFollowersFollowerslist.uprofileurl = uprofileurl;
  }
  final String? rname = jsonConvert.convert<String>(json['rname']);
  if (rname != null) {
    getFollowersFollowerslist.rname = rname;
  }
  final String? rusername = jsonConvert.convert<String>(json['rusername']);
  if (rusername != null) {
    getFollowersFollowerslist.rusername = rusername;
  }
  final String? rprofileurl = jsonConvert.convert<String>(json['rprofileurl']);
  if (rprofileurl != null) {
    getFollowersFollowerslist.rprofileurl = rprofileurl;
  }
  final bool? following = jsonConvert.convert<bool>(json['following']);
  if (following != null) {
    getFollowersFollowerslist.following = following;
  }
  return getFollowersFollowerslist;
}

Map<String, dynamic> $GetFollowersFollowerslistToJson(
    GetFollowersFollowerslist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['uid'] = entity.uid;
  data['uloginid'] = entity.uloginid;
  data['uname'] = entity.uname;
  data['uusername'] = entity.uusername;
  data['uprofileurl'] = entity.uprofileurl;
  data['rname'] = entity.rname;
  data['rusername'] = entity.rusername;
  data['rprofileurl'] = entity.rprofileurl;
  data['following'] = entity.following;
  return data;
}

extension GetFollowersFollowerslistExtension on GetFollowersFollowerslist {
  GetFollowersFollowerslist copyWith({
    String? uid,
    String? uloginid,
    String? uname,
    String? uusername,
    String? uprofileurl,
    String? rname,
    String? rusername,
    String? rprofileurl,
    bool? following,
  }) {
    return GetFollowersFollowerslist()
      ..uid = uid ?? this.uid
      ..uloginid = uloginid ?? this.uloginid
      ..uname = uname ?? this.uname
      ..uusername = uusername ?? this.uusername
      ..uprofileurl = uprofileurl ?? this.uprofileurl
      ..rname = rname ?? this.rname
      ..rusername = rusername ?? this.rusername
      ..rprofileurl = rprofileurl ?? this.rprofileurl
      ..following = following ?? this.following;
  }
}