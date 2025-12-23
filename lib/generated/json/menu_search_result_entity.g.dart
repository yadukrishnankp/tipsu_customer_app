import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/menu_search_result_entity.dart';

MenuSearchResultEntity $MenuSearchResultEntityFromJson(
    Map<String, dynamic> json) {
  final MenuSearchResultEntity menuSearchResultEntity = MenuSearchResultEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    menuSearchResultEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    menuSearchResultEntity.message = message;
  }
  final List<
      MenuSearchResultSearchlist>? searchlist = (json['searchlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<MenuSearchResultSearchlist>(
          e) as MenuSearchResultSearchlist).toList();
  if (searchlist != null) {
    menuSearchResultEntity.searchlist = searchlist;
  }
  return menuSearchResultEntity;
}

Map<String, dynamic> $MenuSearchResultEntityToJson(
    MenuSearchResultEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['searchlist'] = entity.searchlist?.map((v) => v.toJson()).toList();
  return data;
}

extension MenuSearchResultEntityExtension on MenuSearchResultEntity {
  MenuSearchResultEntity copyWith({
    String? response,
    String? message,
    List<MenuSearchResultSearchlist>? searchlist,
  }) {
    return MenuSearchResultEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..searchlist = searchlist ?? this.searchlist;
  }
}

MenuSearchResultSearchlist $MenuSearchResultSearchlistFromJson(
    Map<String, dynamic> json) {
  final MenuSearchResultSearchlist menuSearchResultSearchlist = MenuSearchResultSearchlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    menuSearchResultSearchlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    menuSearchResultSearchlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    menuSearchResultSearchlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    menuSearchResultSearchlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    menuSearchResultSearchlist.category = category;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    menuSearchResultSearchlist.price = price;
  }
  final String? foodtype = jsonConvert.convert<String>(json['foodtype']);
  if (foodtype != null) {
    menuSearchResultSearchlist.foodtype = foodtype;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    menuSearchResultSearchlist.status = status;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    menuSearchResultSearchlist.location = location;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    menuSearchResultSearchlist.type = type;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    menuSearchResultSearchlist.profilename = profilename;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    menuSearchResultSearchlist.profileurl = profileurl;
  }
  final String? restaurantstatus = jsonConvert.convert<String>(
      json['restaurantstatus']);
  if (restaurantstatus != null) {
    menuSearchResultSearchlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    menuSearchResultSearchlist.city = city;
  }
  return menuSearchResultSearchlist;
}

Map<String, dynamic> $MenuSearchResultSearchlistToJson(
    MenuSearchResultSearchlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['price'] = entity.price;
  data['foodtype'] = entity.foodtype;
  data['status'] = entity.status;
  data['location'] = entity.location;
  data['type'] = entity.type;
  data['profilename'] = entity.profilename;
  data['profileurl'] = entity.profileurl;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  return data;
}

extension MenuSearchResultSearchlistExtension on MenuSearchResultSearchlist {
  MenuSearchResultSearchlist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodname,
    String? category,
    String? price,
    String? foodtype,
    String? status,
    String? location,
    String? type,
    String? profilename,
    String? profileurl,
    String? restaurantstatus,
    String? city,
  }) {
    return MenuSearchResultSearchlist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..price = price ?? this.price
      ..foodtype = foodtype ?? this.foodtype
      ..status = status ?? this.status
      ..location = location ?? this.location
      ..type = type ?? this.type
      ..profilename = profilename ?? this.profilename
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city;
  }
}