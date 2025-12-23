import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/other_profile_entity.dart';

OtherProfileEntity $OtherProfileEntityFromJson(Map<String, dynamic> json) {
  final OtherProfileEntity otherProfileEntity = OtherProfileEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    otherProfileEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    otherProfileEntity.message = message;
  }
  final List<
      OtherProfileUserprofiledetails>? userprofiledetails = (json['userprofiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<OtherProfileUserprofiledetails>(
          e) as OtherProfileUserprofiledetails).toList();
  if (userprofiledetails != null) {
    otherProfileEntity.userprofiledetails = userprofiledetails;
  }
  final List<
      OtherProfileRestprofiledetails>? restprofiledetails = (json['restprofiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<OtherProfileRestprofiledetails>(
          e) as OtherProfileRestprofiledetails).toList();
  if (restprofiledetails != null) {
    otherProfileEntity.restprofiledetails = restprofiledetails;
  }
  final List<OtherProfilePostcount>? postcount = (json['postcount'] as List<
      dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<OtherProfilePostcount>(e) as OtherProfilePostcount)
      .toList();
  if (postcount != null) {
    otherProfileEntity.postcount = postcount;
  }
  final bool? following = jsonConvert.convert<bool>(json['Following']);
  if (following != null) {
    otherProfileEntity.following = following;
  }
  return otherProfileEntity;
}

Map<String, dynamic> $OtherProfileEntityToJson(OtherProfileEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['userprofiledetails'] =
      entity.userprofiledetails?.map((v) => v.toJson()).toList();
  data['restprofiledetails'] =
      entity.restprofiledetails?.map((v) => v.toJson()).toList();
  data['postcount'] = entity.postcount?.map((v) => v.toJson()).toList();
  data['Following'] = entity.following;
  return data;
}

extension OtherProfileEntityExtension on OtherProfileEntity {
  OtherProfileEntity copyWith({
    String? response,
    String? message,
    List<OtherProfileUserprofiledetails>? userprofiledetails,
    List<OtherProfileRestprofiledetails>? restprofiledetails,
    List<OtherProfilePostcount>? postcount,
    bool? following,
  }) {
    return OtherProfileEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..userprofiledetails = userprofiledetails ?? this.userprofiledetails
      ..restprofiledetails = restprofiledetails ?? this.restprofiledetails
      ..postcount = postcount ?? this.postcount
      ..following = following ?? this.following;
  }
}

OtherProfileUserprofiledetails $OtherProfileUserprofiledetailsFromJson(
    Map<String, dynamic> json) {
  final OtherProfileUserprofiledetails otherProfileUserprofiledetails = OtherProfileUserprofiledetails();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    otherProfileUserprofiledetails.id = id;
  }
  final String? loginId = jsonConvert.convert<String>(json['login_id']);
  if (loginId != null) {
    otherProfileUserprofiledetails.loginId = loginId;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    otherProfileUserprofiledetails.name = name;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    otherProfileUserprofiledetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    otherProfileUserprofiledetails.username = username;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    otherProfileUserprofiledetails.profileurl = profileurl;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    otherProfileUserprofiledetails.followingcount = followingcount;
  }
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    otherProfileUserprofiledetails.followerscount = followerscount;
  }
  return otherProfileUserprofiledetails;
}

Map<String, dynamic> $OtherProfileUserprofiledetailsToJson(
    OtherProfileUserprofiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['login_id'] = entity.loginId;
  data['name'] = entity.name;
  data['bio'] = entity.bio;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  data['followingcount'] = entity.followingcount;
  data['followerscount'] = entity.followerscount;
  return data;
}

extension OtherProfileUserprofiledetailsExtension on OtherProfileUserprofiledetails {
  OtherProfileUserprofiledetails copyWith({
    int? id,
    String? loginId,
    String? name,
    String? bio,
    String? username,
    dynamic profileurl,
    String? followingcount,
    String? followerscount,
  }) {
    return OtherProfileUserprofiledetails()
      ..id = id ?? this.id
      ..loginId = loginId ?? this.loginId
      ..name = name ?? this.name
      ..bio = bio ?? this.bio
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl
      ..followingcount = followingcount ?? this.followingcount
      ..followerscount = followerscount ?? this.followerscount;
  }
}

OtherProfileRestprofiledetails $OtherProfileRestprofiledetailsFromJson(
    Map<String, dynamic> json) {
  final OtherProfileRestprofiledetails otherProfileRestprofiledetails = OtherProfileRestprofiledetails();
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    otherProfileRestprofiledetails.profilename = profilename;
  }
  final String? website = jsonConvert.convert<String>(json['website']);
  if (website != null) {
    otherProfileRestprofiledetails.website = website;
  }
  final String? profileContactno = jsonConvert.convert<String>(
      json['profile_contactno']);
  if (profileContactno != null) {
    otherProfileRestprofiledetails.profileContactno = profileContactno;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    otherProfileRestprofiledetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    otherProfileRestprofiledetails.username = username;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    otherProfileRestprofiledetails.profileurl = profileurl;
  }
  final String? ploginId = jsonConvert.convert<String>(json['plogin_id']);
  if (ploginId != null) {
    otherProfileRestprofiledetails.ploginId = ploginId;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    otherProfileRestprofiledetails.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    otherProfileRestprofiledetails.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    otherProfileRestprofiledetails.rid = rid;
  }
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    otherProfileRestprofiledetails.followerscount = followerscount;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    otherProfileRestprofiledetails.followingcount = followingcount;
  }
  return otherProfileRestprofiledetails;
}

Map<String, dynamic> $OtherProfileRestprofiledetailsToJson(
    OtherProfileRestprofiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['profilename'] = entity.profilename;
  data['website'] = entity.website;
  data['profile_contactno'] = entity.profileContactno;
  data['bio'] = entity.bio;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  data['plogin_id'] = entity.ploginId;
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['followerscount'] = entity.followerscount;
  data['followingcount'] = entity.followingcount;
  return data;
}

extension OtherProfileRestprofiledetailsExtension on OtherProfileRestprofiledetails {
  OtherProfileRestprofiledetails copyWith({
    String? profilename,
    String? website,
    String? profileContactno,
    String? bio,
    String? username,
    String? profileurl,
    String? ploginId,
    int? id,
    String? rloginId,
    String? rid,
    String? followerscount,
    String? followingcount,
  }) {
    return OtherProfileRestprofiledetails()
      ..profilename = profilename ?? this.profilename
      ..website = website ?? this.website
      ..profileContactno = profileContactno ?? this.profileContactno
      ..bio = bio ?? this.bio
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl
      ..ploginId = ploginId ?? this.ploginId
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..followerscount = followerscount ?? this.followerscount
      ..followingcount = followingcount ?? this.followingcount;
  }
}

OtherProfilePostcount $OtherProfilePostcountFromJson(
    Map<String, dynamic> json) {
  final OtherProfilePostcount otherProfilePostcount = OtherProfilePostcount();
  final int? postcount = jsonConvert.convert<int>(json['postcount']);
  if (postcount != null) {
    otherProfilePostcount.postcount = postcount;
  }
  return otherProfilePostcount;
}

Map<String, dynamic> $OtherProfilePostcountToJson(
    OtherProfilePostcount entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['postcount'] = entity.postcount;
  return data;
}

extension OtherProfilePostcountExtension on OtherProfilePostcount {
  OtherProfilePostcount copyWith({
    int? postcount,
  }) {
    return OtherProfilePostcount()
      ..postcount = postcount ?? this.postcount;
  }
}