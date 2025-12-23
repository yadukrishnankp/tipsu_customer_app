import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_restaurant_profile_edit_entity.dart';

GetRestaurantProfileEditEntity $GetRestaurantProfileEditEntityFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantProfileEditEntity getRestaurantProfileEditEntity = GetRestaurantProfileEditEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getRestaurantProfileEditEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getRestaurantProfileEditEntity.message = message;
  }
  final List<
      GetRestaurantProfileEditProfiledetails>? profiledetails = (json['profiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetRestaurantProfileEditProfiledetails>(
          e) as GetRestaurantProfileEditProfiledetails).toList();
  if (profiledetails != null) {
    getRestaurantProfileEditEntity.profiledetails = profiledetails;
  }
  return getRestaurantProfileEditEntity;
}

Map<String, dynamic> $GetRestaurantProfileEditEntityToJson(
    GetRestaurantProfileEditEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['profiledetails'] =
      entity.profiledetails?.map((v) => v.toJson()).toList();
  return data;
}

extension GetRestaurantProfileEditEntityExtension on GetRestaurantProfileEditEntity {
  GetRestaurantProfileEditEntity copyWith({
    String? response,
    String? message,
    List<GetRestaurantProfileEditProfiledetails>? profiledetails,
  }) {
    return GetRestaurantProfileEditEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..profiledetails = profiledetails ?? this.profiledetails;
  }
}

GetRestaurantProfileEditProfiledetails $GetRestaurantProfileEditProfiledetailsFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantProfileEditProfiledetails getRestaurantProfileEditProfiledetails = GetRestaurantProfileEditProfiledetails();
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    getRestaurantProfileEditProfiledetails.username = username;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    getRestaurantProfileEditProfiledetails.bio = bio;
  }
  final String? website = jsonConvert.convert<String>(json['website']);
  if (website != null) {
    getRestaurantProfileEditProfiledetails.website = website;
  }
  final String? profileContactno = jsonConvert.convert<String>(
      json['profile_contactno']);
  if (profileContactno != null) {
    getRestaurantProfileEditProfiledetails.profileContactno = profileContactno;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getRestaurantProfileEditProfiledetails.profileurl = profileurl;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getRestaurantProfileEditProfiledetails.profilename = profilename;
  }
  return getRestaurantProfileEditProfiledetails;
}

Map<String, dynamic> $GetRestaurantProfileEditProfiledetailsToJson(
    GetRestaurantProfileEditProfiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['username'] = entity.username;
  data['bio'] = entity.bio;
  data['website'] = entity.website;
  data['profile_contactno'] = entity.profileContactno;
  data['profileurl'] = entity.profileurl;
  data['profilename'] = entity.profilename;
  return data;
}

extension GetRestaurantProfileEditProfiledetailsExtension on GetRestaurantProfileEditProfiledetails {
  GetRestaurantProfileEditProfiledetails copyWith({
    String? username,
    String? bio,
    String? website,
    String? profileContactno,
    String? profileurl,
    String? profilename,
  }) {
    return GetRestaurantProfileEditProfiledetails()
      ..username = username ?? this.username
      ..bio = bio ?? this.bio
      ..website = website ?? this.website
      ..profileContactno = profileContactno ?? this.profileContactno
      ..profileurl = profileurl ?? this.profileurl
      ..profilename = profilename ?? this.profilename;
  }
}