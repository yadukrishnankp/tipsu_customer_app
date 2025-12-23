import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_following_entity.dart';

GetFollowingEntity $GetFollowingEntityFromJson(Map<String, dynamic> json) {
  final GetFollowingEntity getFollowingEntity = GetFollowingEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getFollowingEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getFollowingEntity.message = message;
  }
  final List<
      GetFollowingCountdetails>? countdetails = (json['countdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFollowingCountdetails>(
          e) as GetFollowingCountdetails).toList();
  if (countdetails != null) {
    getFollowingEntity.countdetails = countdetails;
  }
  final List<
      GetFollowingFollowinglist>? followinglist = (json['followinglist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFollowingFollowinglist>(
          e) as GetFollowingFollowinglist).toList();
  if (followinglist != null) {
    getFollowingEntity.followinglist = followinglist;
  }
  return getFollowingEntity;
}

Map<String, dynamic> $GetFollowingEntityToJson(GetFollowingEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['countdetails'] = entity.countdetails?.map((v) => v.toJson()).toList();
  data['followinglist'] = entity.followinglist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetFollowingEntityExtension on GetFollowingEntity {
  GetFollowingEntity copyWith({
    String? response,
    String? message,
    List<GetFollowingCountdetails>? countdetails,
    List<GetFollowingFollowinglist>? followinglist,
  }) {
    return GetFollowingEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..countdetails = countdetails ?? this.countdetails
      ..followinglist = followinglist ?? this.followinglist;
  }
}

GetFollowingCountdetails $GetFollowingCountdetailsFromJson(
    Map<String, dynamic> json) {
  final GetFollowingCountdetails getFollowingCountdetails = GetFollowingCountdetails();
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    getFollowingCountdetails.followerscount = followerscount;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    getFollowingCountdetails.followingcount = followingcount;
  }
  return getFollowingCountdetails;
}

Map<String, dynamic> $GetFollowingCountdetailsToJson(
    GetFollowingCountdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['followerscount'] = entity.followerscount;
  data['followingcount'] = entity.followingcount;
  return data;
}

extension GetFollowingCountdetailsExtension on GetFollowingCountdetails {
  GetFollowingCountdetails copyWith({
    String? followerscount,
    String? followingcount,
  }) {
    return GetFollowingCountdetails()
      ..followerscount = followerscount ?? this.followerscount
      ..followingcount = followingcount ?? this.followingcount;
  }
}

GetFollowingFollowinglist $GetFollowingFollowinglistFromJson(
    Map<String, dynamic> json) {
  final GetFollowingFollowinglist getFollowingFollowinglist = GetFollowingFollowinglist();
  final String? uid = jsonConvert.convert<String>(json['uid']);
  if (uid != null) {
    getFollowingFollowinglist.uid = uid;
  }
  final String? uloginid = jsonConvert.convert<String>(json['uloginid']);
  if (uloginid != null) {
    getFollowingFollowinglist.uloginid = uloginid;
  }
  final dynamic uname = json['uname'];
  if (uname != null) {
    getFollowingFollowinglist.uname = uname;
  }
  final dynamic uusername = json['uusername'];
  if (uusername != null) {
    getFollowingFollowinglist.uusername = uusername;
  }
  final dynamic uprofileurl = json['uprofileurl'];
  if (uprofileurl != null) {
    getFollowingFollowinglist.uprofileurl = uprofileurl;
  }
  final String? rname = jsonConvert.convert<String>(json['rname']);
  if (rname != null) {
    getFollowingFollowinglist.rname = rname;
  }
  final String? rusername = jsonConvert.convert<String>(json['rusername']);
  if (rusername != null) {
    getFollowingFollowinglist.rusername = rusername;
  }
  final String? rprofileurl = jsonConvert.convert<String>(json['rprofileurl']);
  if (rprofileurl != null) {
    getFollowingFollowinglist.rprofileurl = rprofileurl;
  }
  final bool? following = jsonConvert.convert<bool>(json['following']);
  if (following != null) {
    getFollowingFollowinglist.following = following;
  }
  return getFollowingFollowinglist;
}

Map<String, dynamic> $GetFollowingFollowinglistToJson(
    GetFollowingFollowinglist entity) {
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

extension GetFollowingFollowinglistExtension on GetFollowingFollowinglist {
  GetFollowingFollowinglist copyWith({
    String? uid,
    String? uloginid,
    dynamic uname,
    dynamic uusername,
    dynamic uprofileurl,
    String? rname,
    String? rusername,
    String? rprofileurl,
    bool? following,
  }) {
    return GetFollowingFollowinglist()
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