import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/top_rated_restaurant_entity.dart';

TopRatedRestaurantEntity $TopRatedRestaurantEntityFromJson(
    Map<String, dynamic> json) {
  final TopRatedRestaurantEntity topRatedRestaurantEntity = TopRatedRestaurantEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    topRatedRestaurantEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    topRatedRestaurantEntity.message = message;
  }
  final List<
      TopRatedRestaurantTopratedlist>? topratedlist = (json['topratedlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<TopRatedRestaurantTopratedlist>(
          e) as TopRatedRestaurantTopratedlist).toList();
  if (topratedlist != null) {
    topRatedRestaurantEntity.topratedlist = topratedlist;
  }
  return topRatedRestaurantEntity;
}

Map<String, dynamic> $TopRatedRestaurantEntityToJson(
    TopRatedRestaurantEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['topratedlist'] = entity.topratedlist?.map((v) => v.toJson()).toList();
  return data;
}

extension TopRatedRestaurantEntityExtension on TopRatedRestaurantEntity {
  TopRatedRestaurantEntity copyWith({
    String? response,
    String? message,
    List<TopRatedRestaurantTopratedlist>? topratedlist,
  }) {
    return TopRatedRestaurantEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..topratedlist = topratedlist ?? this.topratedlist;
  }
}

TopRatedRestaurantTopratedlist $TopRatedRestaurantTopratedlistFromJson(
    Map<String, dynamic> json) {
  final TopRatedRestaurantTopratedlist topRatedRestaurantTopratedlist = TopRatedRestaurantTopratedlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    topRatedRestaurantTopratedlist.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    topRatedRestaurantTopratedlist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    topRatedRestaurantTopratedlist.rloginid = rloginid;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    topRatedRestaurantTopratedlist.date = date;
  }
  final String? time = jsonConvert.convert<String>(json['time']);
  if (time != null) {
    topRatedRestaurantTopratedlist.time = time;
  }
  final String? expdate = jsonConvert.convert<String>(json['expdate']);
  if (expdate != null) {
    topRatedRestaurantTopratedlist.expdate = expdate;
  }
  final String? exptime = jsonConvert.convert<String>(json['exptime']);
  if (exptime != null) {
    topRatedRestaurantTopratedlist.exptime = exptime;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    topRatedRestaurantTopratedlist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    topRatedRestaurantTopratedlist.createddate = createddate;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    topRatedRestaurantTopratedlist.profilename = profilename;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    topRatedRestaurantTopratedlist.profileurl = profileurl;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    topRatedRestaurantTopratedlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    topRatedRestaurantTopratedlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    topRatedRestaurantTopratedlist.location = location;
  }
  return topRatedRestaurantTopratedlist;
}

Map<String, dynamic> $TopRatedRestaurantTopratedlistToJson(
    TopRatedRestaurantTopratedlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['date'] = entity.date;
  data['time'] = entity.time;
  data['expdate'] = entity.expdate;
  data['exptime'] = entity.exptime;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['profilename'] = entity.profilename;
  data['profileurl'] = entity.profileurl;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
  return data;
}

extension TopRatedRestaurantTopratedlistExtension on TopRatedRestaurantTopratedlist {
  TopRatedRestaurantTopratedlist copyWith({
    int? id,
    String? rid,
    String? rloginid,
    String? date,
    String? time,
    String? expdate,
    String? exptime,
    String? status,
    String? createddate,
    String? profilename,
    String? profileurl,
    dynamic restaurantstatus,
    String? city,
    String? location,
  }) {
    return TopRatedRestaurantTopratedlist()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..date = date ?? this.date
      ..time = time ?? this.time
      ..expdate = expdate ?? this.expdate
      ..exptime = exptime ?? this.exptime
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..profilename = profilename ?? this.profilename
      ..profileurl = profileurl ?? this.profileurl
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location;
  }
}