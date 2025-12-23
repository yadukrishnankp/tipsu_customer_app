import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/restaurant_list_entity.dart';

RestaurantListEntity $RestaurantListEntityFromJson(Map<String, dynamic> json) {
  final RestaurantListEntity restaurantListEntity = RestaurantListEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    restaurantListEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    restaurantListEntity.message = message;
  }
  final List<
      RestaurantListRestaurantlist>? restaurantlist = (json['restaurantlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<RestaurantListRestaurantlist>(
          e) as RestaurantListRestaurantlist).toList();
  if (restaurantlist != null) {
    restaurantListEntity.restaurantlist = restaurantlist;
  }
  return restaurantListEntity;
}

Map<String, dynamic> $RestaurantListEntityToJson(RestaurantListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['restaurantlist'] =
      entity.restaurantlist?.map((v) => v.toJson()).toList();
  return data;
}

extension RestaurantListEntityExtension on RestaurantListEntity {
  RestaurantListEntity copyWith({
    String? response,
    String? message,
    List<RestaurantListRestaurantlist>? restaurantlist,
  }) {
    return RestaurantListEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..restaurantlist = restaurantlist ?? this.restaurantlist;
  }
}

RestaurantListRestaurantlist $RestaurantListRestaurantlistFromJson(
    Map<String, dynamic> json) {
  final RestaurantListRestaurantlist restaurantListRestaurantlist = RestaurantListRestaurantlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    restaurantListRestaurantlist.id = id;
  }
  final String? loginId = jsonConvert.convert<String>(json['login_id']);
  if (loginId != null) {
    restaurantListRestaurantlist.loginId = loginId;
  }
  final String? restauratname = jsonConvert.convert<String>(
      json['restauratname']);
  if (restauratname != null) {
    restaurantListRestaurantlist.restauratname = restauratname;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    restaurantListRestaurantlist.imageurl = imageurl;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    restaurantListRestaurantlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    restaurantListRestaurantlist.location = location;
  }
  return restaurantListRestaurantlist;
}

Map<String, dynamic> $RestaurantListRestaurantlistToJson(
    RestaurantListRestaurantlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['login_id'] = entity.loginId;
  data['restauratname'] = entity.restauratname;
  data['imageurl'] = entity.imageurl;
  data['city'] = entity.city;
  data['location'] = entity.location;
  return data;
}

extension RestaurantListRestaurantlistExtension on RestaurantListRestaurantlist {
  RestaurantListRestaurantlist copyWith({
    int? id,
    String? loginId,
    String? restauratname,
    String? imageurl,
    String? city,
    String? location,
  }) {
    return RestaurantListRestaurantlist()
      ..id = id ?? this.id
      ..loginId = loginId ?? this.loginId
      ..restauratname = restauratname ?? this.restauratname
      ..imageurl = imageurl ?? this.imageurl
      ..city = city ?? this.city
      ..location = location ?? this.location;
  }
}