import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/user_profile_details_entity.dart';

UserProfileDetailsEntity $UserProfileDetailsEntityFromJson(
    Map<String, dynamic> json) {
  final UserProfileDetailsEntity userProfileDetailsEntity = UserProfileDetailsEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    userProfileDetailsEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    userProfileDetailsEntity.message = message;
  }
  final List<
      UserProfileDetailsUserdetails>? userdetails = (json['userdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<UserProfileDetailsUserdetails>(
          e) as UserProfileDetailsUserdetails).toList();
  if (userdetails != null) {
    userProfileDetailsEntity.userdetails = userdetails;
  }
  final List<
      UserProfileDetailsRestaurantdetails>? restaurantdetails = (json['restaurantdetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<UserProfileDetailsRestaurantdetails>(
          e) as UserProfileDetailsRestaurantdetails).toList();
  if (restaurantdetails != null) {
    userProfileDetailsEntity.restaurantdetails = restaurantdetails;
  }
  return userProfileDetailsEntity;
}

Map<String, dynamic> $UserProfileDetailsEntityToJson(
    UserProfileDetailsEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['userdetails'] = entity.userdetails?.map((v) => v.toJson()).toList();
  data['restaurantdetails'] =
      entity.restaurantdetails?.map((v) => v.toJson()).toList();
  return data;
}

extension UserProfileDetailsEntityExtension on UserProfileDetailsEntity {
  UserProfileDetailsEntity copyWith({
    String? response,
    String? message,
    List<UserProfileDetailsUserdetails>? userdetails,
    List<UserProfileDetailsRestaurantdetails>? restaurantdetails,
  }) {
    return UserProfileDetailsEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..userdetails = userdetails ?? this.userdetails
      ..restaurantdetails = restaurantdetails ?? this.restaurantdetails;
  }
}

UserProfileDetailsUserdetails $UserProfileDetailsUserdetailsFromJson(
    Map<String, dynamic> json) {
  final UserProfileDetailsUserdetails userProfileDetailsUserdetails = UserProfileDetailsUserdetails();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    userProfileDetailsUserdetails.id = id;
  }
  final String? loginId = jsonConvert.convert<String>(json['login_id']);
  if (loginId != null) {
    userProfileDetailsUserdetails.loginId = loginId;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    userProfileDetailsUserdetails.name = name;
  }
  final String? gender = jsonConvert.convert<String>(json['gender']);
  if (gender != null) {
    userProfileDetailsUserdetails.gender = gender;
  }
  final String? dob = jsonConvert.convert<String>(json['dob']);
  if (dob != null) {
    userProfileDetailsUserdetails.dob = dob;
  }
  final String? phone = jsonConvert.convert<String>(json['phone']);
  if (phone != null) {
    userProfileDetailsUserdetails.phone = phone;
  }
  final String? email = jsonConvert.convert<String>(json['email']);
  if (email != null) {
    userProfileDetailsUserdetails.email = email;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    userProfileDetailsUserdetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    userProfileDetailsUserdetails.username = username;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    userProfileDetailsUserdetails.profileurl = profileurl;
  }
  return userProfileDetailsUserdetails;
}

Map<String, dynamic> $UserProfileDetailsUserdetailsToJson(
    UserProfileDetailsUserdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['login_id'] = entity.loginId;
  data['name'] = entity.name;
  data['gender'] = entity.gender;
  data['dob'] = entity.dob;
  data['phone'] = entity.phone;
  data['email'] = entity.email;
  data['bio'] = entity.bio;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  return data;
}

extension UserProfileDetailsUserdetailsExtension on UserProfileDetailsUserdetails {
  UserProfileDetailsUserdetails copyWith({
    int? id,
    String? loginId,
    String? name,
    String? gender,
    String? dob,
    String? phone,
    String? email,
    String? bio,
    String? username,
    String? profileurl,
  }) {
    return UserProfileDetailsUserdetails()
      ..id = id ?? this.id
      ..loginId = loginId ?? this.loginId
      ..name = name ?? this.name
      ..gender = gender ?? this.gender
      ..dob = dob ?? this.dob
      ..phone = phone ?? this.phone
      ..email = email ?? this.email
      ..bio = bio ?? this.bio
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl;
  }
}

UserProfileDetailsRestaurantdetails $UserProfileDetailsRestaurantdetailsFromJson(
    Map<String, dynamic> json) {
  final UserProfileDetailsRestaurantdetails userProfileDetailsRestaurantdetails = UserProfileDetailsRestaurantdetails();
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    userProfileDetailsRestaurantdetails.profilename = profilename;
  }
  final String? website = jsonConvert.convert<String>(json['website']);
  if (website != null) {
    userProfileDetailsRestaurantdetails.website = website;
  }
  final String? profileContactno = jsonConvert.convert<String>(
      json['profile_contactno']);
  if (profileContactno != null) {
    userProfileDetailsRestaurantdetails.profileContactno = profileContactno;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    userProfileDetailsRestaurantdetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    userProfileDetailsRestaurantdetails.username = username;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    userProfileDetailsRestaurantdetails.profileurl = profileurl;
  }
  final String? ploginId = jsonConvert.convert<String>(json['plogin_id']);
  if (ploginId != null) {
    userProfileDetailsRestaurantdetails.ploginId = ploginId;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    userProfileDetailsRestaurantdetails.id = id;
  }
  return userProfileDetailsRestaurantdetails;
}

Map<String, dynamic> $UserProfileDetailsRestaurantdetailsToJson(
    UserProfileDetailsRestaurantdetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['profilename'] = entity.profilename;
  data['website'] = entity.website;
  data['profile_contactno'] = entity.profileContactno;
  data['bio'] = entity.bio;
  data['username'] = entity.username;
  data['profileurl'] = entity.profileurl;
  data['plogin_id'] = entity.ploginId;
  data['id'] = entity.id;
  return data;
}

extension UserProfileDetailsRestaurantdetailsExtension on UserProfileDetailsRestaurantdetails {
  UserProfileDetailsRestaurantdetails copyWith({
    String? profilename,
    String? website,
    String? profileContactno,
    String? bio,
    String? username,
    String? profileurl,
    String? ploginId,
    int? id,
  }) {
    return UserProfileDetailsRestaurantdetails()
      ..profilename = profilename ?? this.profilename
      ..website = website ?? this.website
      ..profileContactno = profileContactno ?? this.profileContactno
      ..bio = bio ?? this.bio
      ..username = username ?? this.username
      ..profileurl = profileurl ?? this.profileurl
      ..ploginId = ploginId ?? this.ploginId
      ..id = id ?? this.id;
  }
}