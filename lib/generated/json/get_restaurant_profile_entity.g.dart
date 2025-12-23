import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_restaurant_profile_entity.dart';

GetRestaurantProfileEntity $GetRestaurantProfileEntityFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantProfileEntity getRestaurantProfileEntity = GetRestaurantProfileEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getRestaurantProfileEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getRestaurantProfileEntity.message = message;
  }
  final List<
      GetRestaurantProfileSelfprofiledetails>? selfprofiledetails = (json['selfprofiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetRestaurantProfileSelfprofiledetails>(
          e) as GetRestaurantProfileSelfprofiledetails).toList();
  if (selfprofiledetails != null) {
    getRestaurantProfileEntity.selfprofiledetails = selfprofiledetails;
  }
  final List<
      GetRestaurantProfilePostcount>? postcount = (json['postcount'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetRestaurantProfilePostcount>(
          e) as GetRestaurantProfilePostcount).toList();
  if (postcount != null) {
    getRestaurantProfileEntity.postcount = postcount;
  }
  return getRestaurantProfileEntity;
}

Map<String, dynamic> $GetRestaurantProfileEntityToJson(
    GetRestaurantProfileEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['selfprofiledetails'] =
      entity.selfprofiledetails?.map((v) => v.toJson()).toList();
  data['postcount'] = entity.postcount?.map((v) => v.toJson()).toList();
  return data;
}

extension GetRestaurantProfileEntityExtension on GetRestaurantProfileEntity {
  GetRestaurantProfileEntity copyWith({
    String? response,
    String? message,
    List<GetRestaurantProfileSelfprofiledetails>? selfprofiledetails,
    List<GetRestaurantProfilePostcount>? postcount,
  }) {
    return GetRestaurantProfileEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..selfprofiledetails = selfprofiledetails ?? this.selfprofiledetails
      ..postcount = postcount ?? this.postcount;
  }
}

GetRestaurantProfileSelfprofiledetails $GetRestaurantProfileSelfprofiledetailsFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantProfileSelfprofiledetails getRestaurantProfileSelfprofiledetails = GetRestaurantProfileSelfprofiledetails();
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    getRestaurantProfileSelfprofiledetails.username = username;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    getRestaurantProfileSelfprofiledetails.bio = bio;
  }
  final String? website = jsonConvert.convert<String>(json['website']);
  if (website != null) {
    getRestaurantProfileSelfprofiledetails.website = website;
  }
  final String? profileContactno = jsonConvert.convert<String>(
      json['profile_contactno']);
  if (profileContactno != null) {
    getRestaurantProfileSelfprofiledetails.profileContactno = profileContactno;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getRestaurantProfileSelfprofiledetails.profileurl = profileurl;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getRestaurantProfileSelfprofiledetails.profilename = profilename;
  }
  final String? followerscount = jsonConvert.convert<String>(
      json['followerscount']);
  if (followerscount != null) {
    getRestaurantProfileSelfprofiledetails.followerscount = followerscount;
  }
  final String? followingcount = jsonConvert.convert<String>(
      json['followingcount']);
  if (followingcount != null) {
    getRestaurantProfileSelfprofiledetails.followingcount = followingcount;
  }
  return getRestaurantProfileSelfprofiledetails;
}

Map<String, dynamic> $GetRestaurantProfileSelfprofiledetailsToJson(
    GetRestaurantProfileSelfprofiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['username'] = entity.username;
  data['bio'] = entity.bio;
  data['website'] = entity.website;
  data['profile_contactno'] = entity.profileContactno;
  data['profileurl'] = entity.profileurl;
  data['profilename'] = entity.profilename;
  data['followerscount'] = entity.followerscount;
  data['followingcount'] = entity.followingcount;
  return data;
}

extension GetRestaurantProfileSelfprofiledetailsExtension on GetRestaurantProfileSelfprofiledetails {
  GetRestaurantProfileSelfprofiledetails copyWith({
    String? username,
    String? bio,
    String? website,
    String? profileContactno,
    String? profileurl,
    String? profilename,
    String? followerscount,
    String? followingcount,
  }) {
    return GetRestaurantProfileSelfprofiledetails()
      ..username = username ?? this.username
      ..bio = bio ?? this.bio
      ..website = website ?? this.website
      ..profileContactno = profileContactno ?? this.profileContactno
      ..profileurl = profileurl ?? this.profileurl
      ..profilename = profilename ?? this.profilename
      ..followerscount = followerscount ?? this.followerscount
      ..followingcount = followingcount ?? this.followingcount;
  }
}

GetRestaurantProfilePostcount $GetRestaurantProfilePostcountFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantProfilePostcount getRestaurantProfilePostcount = GetRestaurantProfilePostcount();
  final int? postcount = jsonConvert.convert<int>(json['postcount']);
  if (postcount != null) {
    getRestaurantProfilePostcount.postcount = postcount;
  }
  return getRestaurantProfilePostcount;
}

Map<String, dynamic> $GetRestaurantProfilePostcountToJson(
    GetRestaurantProfilePostcount entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['postcount'] = entity.postcount;
  return data;
}

extension GetRestaurantProfilePostcountExtension on GetRestaurantProfilePostcount {
  GetRestaurantProfilePostcount copyWith({
    int? postcount,
  }) {
    return GetRestaurantProfilePostcount()
      ..postcount = postcount ?? this.postcount;
  }
}