import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_search_by_id_entity.dart';

GetSearchByIdEntity $GetSearchByIdEntityFromJson(Map<String, dynamic> json) {
  final GetSearchByIdEntity getSearchByIdEntity = GetSearchByIdEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getSearchByIdEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getSearchByIdEntity.message = message;
  }
  final List<
      GetSearchByIdRestaurantlist>? restaurantlist = (json['restaurantlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetSearchByIdRestaurantlist>(
          e) as GetSearchByIdRestaurantlist).toList();
  if (restaurantlist != null) {
    getSearchByIdEntity.restaurantlist = restaurantlist;
  }
  return getSearchByIdEntity;
}

Map<String, dynamic> $GetSearchByIdEntityToJson(GetSearchByIdEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['restaurantlist'] =
      entity.restaurantlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetSearchByIdEntityExtension on GetSearchByIdEntity {
  GetSearchByIdEntity copyWith({
    String? response,
    String? message,
    List<GetSearchByIdRestaurantlist>? restaurantlist,
  }) {
    return GetSearchByIdEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..restaurantlist = restaurantlist ?? this.restaurantlist;
  }
}

GetSearchByIdRestaurantlist $GetSearchByIdRestaurantlistFromJson(
    Map<String, dynamic> json) {
  final GetSearchByIdRestaurantlist getSearchByIdRestaurantlist = GetSearchByIdRestaurantlist();
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getSearchByIdRestaurantlist.rid = rid;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getSearchByIdRestaurantlist.rloginId = rloginId;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getSearchByIdRestaurantlist.profilename = profilename;
  }
  final dynamic profileurl = json['profileurl'];
  if (profileurl != null) {
    getSearchByIdRestaurantlist.profileurl = profileurl;
  }
  final String? restaurantstatus = jsonConvert.convert<String>(
      json['restaurantstatus']);
  if (restaurantstatus != null) {
    getSearchByIdRestaurantlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getSearchByIdRestaurantlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getSearchByIdRestaurantlist.location = location;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getSearchByIdRestaurantlist.type = type;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getSearchByIdRestaurantlist.status = status;
  }
  return getSearchByIdRestaurantlist;
}

Map<String, dynamic> $GetSearchByIdRestaurantlistToJson(
    GetSearchByIdRestaurantlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['rid'] = entity.rid;
  data['rlogin_id'] = entity.rloginId;
  data['profilename'] = entity.profilename;
  data['profileurl'] = entity.profileurl;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
  data['type'] = entity.type;
  data['status'] = entity.status;
  return data;
}

extension GetSearchByIdRestaurantlistExtension on GetSearchByIdRestaurantlist {
  GetSearchByIdRestaurantlist copyWith({
    String? rid,
    String? rloginId,
    String? profilename,
    dynamic profileurl,
    String? restaurantstatus,
    String? city,
    String? location,
    String? type,
    String? status,
  }) {
    return GetSearchByIdRestaurantlist()
      ..rid = rid ?? this.rid
      ..rloginId = rloginId ?? this.rloginId
      ..profilename = profilename ?? this.profilename
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location
      ..type = type ?? this.type
      ..status = status ?? this.status;
  }
}