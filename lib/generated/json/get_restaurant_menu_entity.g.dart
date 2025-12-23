import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_restaurant_menu_entity.dart';

GetRestaurantMenuEntity $GetRestaurantMenuEntityFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantMenuEntity getRestaurantMenuEntity = GetRestaurantMenuEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getRestaurantMenuEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getRestaurantMenuEntity.message = message;
  }
  final List<
      GetRestaurantMenuRestaurantlist>? restaurantlist = (json['restaurantlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetRestaurantMenuRestaurantlist>(
          e) as GetRestaurantMenuRestaurantlist).toList();
  if (restaurantlist != null) {
    getRestaurantMenuEntity.restaurantlist = restaurantlist;
  }
  return getRestaurantMenuEntity;
}

Map<String, dynamic> $GetRestaurantMenuEntityToJson(
    GetRestaurantMenuEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['restaurantlist'] =
      entity.restaurantlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetRestaurantMenuEntityExtension on GetRestaurantMenuEntity {
  GetRestaurantMenuEntity copyWith({
    String? response,
    String? message,
    List<GetRestaurantMenuRestaurantlist>? restaurantlist,
  }) {
    return GetRestaurantMenuEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..restaurantlist = restaurantlist ?? this.restaurantlist;
  }
}

GetRestaurantMenuRestaurantlist $GetRestaurantMenuRestaurantlistFromJson(
    Map<String, dynamic> json) {
  final GetRestaurantMenuRestaurantlist getRestaurantMenuRestaurantlist = GetRestaurantMenuRestaurantlist();
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getRestaurantMenuRestaurantlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getRestaurantMenuRestaurantlist.rid = rid;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getRestaurantMenuRestaurantlist.profilename = profilename;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getRestaurantMenuRestaurantlist.profileurl = profileurl;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getRestaurantMenuRestaurantlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getRestaurantMenuRestaurantlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getRestaurantMenuRestaurantlist.location = location;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getRestaurantMenuRestaurantlist.type = type;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getRestaurantMenuRestaurantlist.status = status;
  }
  return getRestaurantMenuRestaurantlist;
}

Map<String, dynamic> $GetRestaurantMenuRestaurantlistToJson(
    GetRestaurantMenuRestaurantlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['profilename'] = entity.profilename;
  data['profileurl'] = entity.profileurl;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
  data['type'] = entity.type;
  data['status'] = entity.status;
  return data;
}

extension GetRestaurantMenuRestaurantlistExtension on GetRestaurantMenuRestaurantlist {
  GetRestaurantMenuRestaurantlist copyWith({
    String? rloginId,
    String? rid,
    String? profilename,
    String? profileurl,
    dynamic restaurantstatus,
    String? city,
    String? location,
    String? type,
    String? status,
  }) {
    return GetRestaurantMenuRestaurantlist()
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..profilename = profilename ?? this.profilename
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location
      ..type = type ?? this.type
      ..status = status ?? this.status;
  }
}