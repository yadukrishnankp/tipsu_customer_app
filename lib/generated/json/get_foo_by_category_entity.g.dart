import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_foo_by_category_entity.dart';

GetFooByCategoryEntity $GetFooByCategoryEntityFromJson(
    Map<String, dynamic> json) {
  final GetFooByCategoryEntity getFooByCategoryEntity = GetFooByCategoryEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getFooByCategoryEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getFooByCategoryEntity.message = message;
  }
  final List<GetFooByCategoryFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetFooByCategoryFoodlist>(
          e) as GetFooByCategoryFoodlist).toList();
  if (foodlist != null) {
    getFooByCategoryEntity.foodlist = foodlist;
  }
  return getFooByCategoryEntity;
}

Map<String, dynamic> $GetFooByCategoryEntityToJson(
    GetFooByCategoryEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetFooByCategoryEntityExtension on GetFooByCategoryEntity {
  GetFooByCategoryEntity copyWith({
    String? response,
    String? message,
    List<GetFooByCategoryFoodlist>? foodlist,
  }) {
    return GetFooByCategoryEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..foodlist = foodlist ?? this.foodlist;
  }
}

GetFooByCategoryFoodlist $GetFooByCategoryFoodlistFromJson(
    Map<String, dynamic> json) {
  final GetFooByCategoryFoodlist getFooByCategoryFoodlist = GetFooByCategoryFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getFooByCategoryFoodlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getFooByCategoryFoodlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getFooByCategoryFoodlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getFooByCategoryFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getFooByCategoryFoodlist.category = category;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getFooByCategoryFoodlist.title = title;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getFooByCategoryFoodlist.packaging = packaging;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getFooByCategoryFoodlist.gst = gst;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getFooByCategoryFoodlist.total = total;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getFooByCategoryFoodlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getFooByCategoryFoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getFooByCategoryFoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getFooByCategoryFoodlist.type = type;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getFooByCategoryFoodlist.description = description;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getFooByCategoryFoodlist.status = status;
  }
  final String? orderstatus = jsonConvert.convert<String>(json['orderstatus']);
  if (orderstatus != null) {
    getFooByCategoryFoodlist.orderstatus = orderstatus;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getFooByCategoryFoodlist.createddate = createddate;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getFooByCategoryFoodlist.profilename = profilename;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getFooByCategoryFoodlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getFooByCategoryFoodlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getFooByCategoryFoodlist.location = location;
  }
  final String? cutprice = jsonConvert.convert<String>(json['cutprice']);
  if (cutprice != null) {
    getFooByCategoryFoodlist.cutprice = cutprice;
  }
  return getFooByCategoryFoodlist;
}

Map<String, dynamic> $GetFooByCategoryFoodlistToJson(
    GetFooByCategoryFoodlist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rlogin_id'] = entity.rloginId;
  data['rid'] = entity.rid;
  data['foodname'] = entity.foodname;
  data['category'] = entity.category;
  data['title'] = entity.title;
  data['packaging'] = entity.packaging;
  data['gst'] = entity.gst;
  data['total'] = entity.total;
  data['preparationtime'] = entity.preparationtime;
  data['imageurl'] = entity.imageurl;
  data['price'] = entity.price;
  data['type'] = entity.type;
  data['description'] = entity.description;
  data['status'] = entity.status;
  data['orderstatus'] = entity.orderstatus;
  data['createddate'] = entity.createddate;
  data['profilename'] = entity.profilename;
  data['restaurantstatus'] = entity.restaurantstatus;
  data['city'] = entity.city;
  data['location'] = entity.location;
  data['cutprice'] = entity.cutprice;
  return data;
}

extension GetFooByCategoryFoodlistExtension on GetFooByCategoryFoodlist {
  GetFooByCategoryFoodlist copyWith({
    int? id,
    String? rloginId,
    String? rid,
    String? foodname,
    String? category,
    String? title,
    String? packaging,
    String? gst,
    String? total,
    String? preparationtime,
    String? imageurl,
    String? price,
    String? type,
    String? description,
    String? status,
    String? orderstatus,
    String? createddate,
    String? profilename,
    dynamic restaurantstatus,
    String? city,
    String? location,
    String? cutprice,
  }) {
    return GetFooByCategoryFoodlist()
      ..id = id ?? this.id
      ..rloginId = rloginId ?? this.rloginId
      ..rid = rid ?? this.rid
      ..foodname = foodname ?? this.foodname
      ..category = category ?? this.category
      ..title = title ?? this.title
      ..packaging = packaging ?? this.packaging
      ..gst = gst ?? this.gst
      ..total = total ?? this.total
      ..preparationtime = preparationtime ?? this.preparationtime
      ..imageurl = imageurl ?? this.imageurl
      ..price = price ?? this.price
      ..type = type ?? this.type
      ..description = description ?? this.description
      ..status = status ?? this.status
      ..orderstatus = orderstatus ?? this.orderstatus
      ..createddate = createddate ?? this.createddate
      ..profilename = profilename ?? this.profilename
      ..restaurantstatus = restaurantstatus ?? this.restaurantstatus
      ..city = city ?? this.city
      ..location = location ?? this.location
      ..cutprice = cutprice ?? this.cutprice;
  }
}