import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/profile_details_entity.dart';

ProfileDetailsEntity $ProfileDetailsEntityFromJson(Map<String, dynamic> json) {
  final ProfileDetailsEntity profileDetailsEntity = ProfileDetailsEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    profileDetailsEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    profileDetailsEntity.message = message;
  }
  final List<
      ProfileDetailsProfiledetails>? profiledetails = (json['profiledetails'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<ProfileDetailsProfiledetails>(
          e) as ProfileDetailsProfiledetails).toList();
  if (profiledetails != null) {
    profileDetailsEntity.profiledetails = profiledetails;
  }
  return profileDetailsEntity;
}

Map<String, dynamic> $ProfileDetailsEntityToJson(ProfileDetailsEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['profiledetails'] =
      entity.profiledetails?.map((v) => v.toJson()).toList();
  return data;
}

extension ProfileDetailsEntityExtension on ProfileDetailsEntity {
  ProfileDetailsEntity copyWith({
    String? response,
    String? message,
    List<ProfileDetailsProfiledetails>? profiledetails,
  }) {
    return ProfileDetailsEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..profiledetails = profiledetails ?? this.profiledetails;
  }
}

ProfileDetailsProfiledetails $ProfileDetailsProfiledetailsFromJson(
    Map<String, dynamic> json) {
  final ProfileDetailsProfiledetails profileDetailsProfiledetails = ProfileDetailsProfiledetails();
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    profileDetailsProfiledetails.name = name;
  }
  final String? gender = jsonConvert.convert<String>(json['gender']);
  if (gender != null) {
    profileDetailsProfiledetails.gender = gender;
  }
  final String? dob = jsonConvert.convert<String>(json['dob']);
  if (dob != null) {
    profileDetailsProfiledetails.dob = dob;
  }
  final String? phone = jsonConvert.convert<String>(json['phone']);
  if (phone != null) {
    profileDetailsProfiledetails.phone = phone;
  }
  final String? email = jsonConvert.convert<String>(json['email']);
  if (email != null) {
    profileDetailsProfiledetails.email = email;
  }
  final String? bio = jsonConvert.convert<String>(json['bio']);
  if (bio != null) {
    profileDetailsProfiledetails.bio = bio;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    profileDetailsProfiledetails.username = username;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    profileDetailsProfiledetails.profileurl = profileurl;
  }
  return profileDetailsProfiledetails;
}

Map<String, dynamic> $ProfileDetailsProfiledetailsToJson(
    ProfileDetailsProfiledetails entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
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

extension ProfileDetailsProfiledetailsExtension on ProfileDetailsProfiledetails {
  ProfileDetailsProfiledetails copyWith({
    String? name,
    String? gender,
    String? dob,
    String? phone,
    String? email,
    String? bio,
    String? username,
    String? profileurl,
  }) {
    return ProfileDetailsProfiledetails()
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