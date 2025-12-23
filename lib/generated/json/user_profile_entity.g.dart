import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/user_profile_entity.dart';

UserProfileEntity $UserProfileEntityFromJson(Map<String, dynamic> json) {
  final UserProfileEntity userProfileEntity = UserProfileEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    userProfileEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    userProfileEntity.message = message;
  }
  final List<
      UserProfileSelfprofiledetails>? selfprofiledetails = (json['selfprofiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<UserProfileSelfprofiledetails>(
          e) as UserProfileSelfprofiledetails).toList();
  if (selfprofiledetails != null) {
    userProfileEntity.selfprofiledetails = selfprofiledetails;
  }
  return userProfileEntity;
}

Map<String, dynamic> $UserProfileEntityToJson(UserProfileEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['selfprofiledetails'] =
      entity.selfprofiledetails?.map((v) => v.toJson()).toList();
  return data;
}

extension UserProfileEntityExtension on UserProfileEntity {
  UserProfileEntity copyWith({
    String? response,
    String? message,
    List<UserProfileSelfprofiledetails>? selfprofiledetails,
  }) {
    return UserProfileEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..selfprofiledetails = selfprofiledetails ?? this.selfprofiledetails;
  }
}

UserProfileSelfprofiledetails $UserProfileSelfprofiledetailsFromJson(
    Map<String, dynamic> json) {
  final UserProfileSelfprofiledetails userProfileSelfprofiledetails = UserProfileSelfprofiledetails();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    userProfileSelfprofiledetails.id = id;
  }
  final String? loginId = jsonConvert.convert<String>(json['login_id']);
  if (loginId != null) {
    userProfileSelfprofiledetails.loginId = loginId;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    userProfileSelfprofiledetails.name = name;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    userProfileSelfprofiledetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    userProfileSelfprofiledetails.username = username;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    userProfileSelfprofiledetails.profileurl = profileurl;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    userProfileSelfprofiledetails.followingcount = followingcount;
  }
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    userProfileSelfprofiledetails.followerscount = followerscount;
  }
  final int? postcount = jsonConvert.convert<int>(json['postcount']);
  if (postcount != null) {
    userProfileSelfprofiledetails.postcount = postcount;
  }
  return userProfileSelfprofiledetails;
}

Map<String, dynamic> $UserProfileSelfprofiledetailsToJson(
    UserProfileSelfprofiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['login_id'] = entity.loginId;
  data['name'] = entity.name;
  data['bio'] = entity.bio;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  data['followingcount'] = entity.followingcount;
  data['followerscount'] = entity.followerscount;
  data['postcount'] = entity.postcount;
  return data;
}

extension UserProfileSelfprofiledetailsExtension on UserProfileSelfprofiledetails {
  UserProfileSelfprofiledetails copyWith({
    int? id,
    String? loginId,
    String? name,
    String? bio,
    String? username,
    dynamic profileurl,
    String? followingcount,
    String? followerscount,
    int? postcount,
  }) {
    return UserProfileSelfprofiledetails()
      ..id = id ?? this.id
      ..loginId = loginId ?? this.loginId
      ..name = name ?? this.name
      ..bio = bio ?? this.bio
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl
      ..followingcount = followingcount ?? this.followingcount
      ..followerscount = followerscount ?? this.followerscount
      ..postcount = postcount ?? this.postcount;
  }
}