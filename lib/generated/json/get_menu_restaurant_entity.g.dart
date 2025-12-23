import 'package:tipsu_user_app/generated/json/base/json_convert_content.dart';
import 'package:tipsu_user_app/Domain/model/get_menu_restaurant_entity.dart';

GetMenuRestaurantEntity $GetMenuRestaurantEntityFromJson(
    Map<String, dynamic> json) {
  final GetMenuRestaurantEntity getMenuRestaurantEntity = GetMenuRestaurantEntity();
  final String? response = jsonConvert.convert<String>(json['response']);
  if (response != null) {
    getMenuRestaurantEntity.response = response;
  }
  final String? message = jsonConvert.convert<String>(json['message']);
  if (message != null) {
    getMenuRestaurantEntity.message = message;
  }
  final List<
      GetMenuRestaurantRestaurantlist>? restaurantlist = (json['restaurantlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetMenuRestaurantRestaurantlist>(
          e) as GetMenuRestaurantRestaurantlist).toList();
  if (restaurantlist != null) {
    getMenuRestaurantEntity.restaurantlist = restaurantlist;
  }
  final List<
      GetMenuRestaurantDealslist>? dealslist = (json['dealslist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetMenuRestaurantDealslist>(
          e) as GetMenuRestaurantDealslist).toList();
  if (dealslist != null) {
    getMenuRestaurantEntity.dealslist = dealslist;
  }
  final List<
      GetMenuRestaurantCategorylist>? categorylist = (json['categorylist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetMenuRestaurantCategorylist>(
          e) as GetMenuRestaurantCategorylist).toList();
  if (categorylist != null) {
    getMenuRestaurantEntity.categorylist = categorylist;
  }
  final List<GetMenuRestaurantFoodlist>? foodlist = (json['foodlist'] as List<
      dynamic>?)?.map(
          (e) =>
      jsonConvert.convert<GetMenuRestaurantFoodlist>(
          e) as GetMenuRestaurantFoodlist).toList();
  if (foodlist != null) {
    getMenuRestaurantEntity.foodlist = foodlist;
  }
  return getMenuRestaurantEntity;
}

Map<String, dynamic> $GetMenuRestaurantEntityToJson(
    GetMenuRestaurantEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['response'] = entity.response;
  data['message'] = entity.message;
  data['restaurantlist'] =
      entity.restaurantlist?.map((v) => v.toJson()).toList();
  data['dealslist'] = entity.dealslist?.map((v) => v.toJson()).toList();
  data['categorylist'] = entity.categorylist?.map((v) => v.toJson()).toList();
  data['foodlist'] = entity.foodlist?.map((v) => v.toJson()).toList();
  return data;
}

extension GetMenuRestaurantEntityExtension on GetMenuRestaurantEntity {
  GetMenuRestaurantEntity copyWith({
    String? response,
    String? message,
    List<GetMenuRestaurantRestaurantlist>? restaurantlist,
    List<GetMenuRestaurantDealslist>? dealslist,
    List<GetMenuRestaurantCategorylist>? categorylist,
    List<GetMenuRestaurantFoodlist>? foodlist,
  }) {
    return GetMenuRestaurantEntity()
      ..response = response ?? this.response
      ..message = message ?? this.message
      ..restaurantlist = restaurantlist ?? this.restaurantlist
      ..dealslist = dealslist ?? this.dealslist
      ..categorylist = categorylist ?? this.categorylist
      ..foodlist = foodlist ?? this.foodlist;
  }
}

GetMenuRestaurantRestaurantlist $GetMenuRestaurantRestaurantlistFromJson(
    Map<String, dynamic> json) {
  final GetMenuRestaurantRestaurantlist getMenuRestaurantRestaurantlist = GetMenuRestaurantRestaurantlist();
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getMenuRestaurantRestaurantlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getMenuRestaurantRestaurantlist.rid = rid;
  }
  final String? profilename = jsonConvert.convert<String>(json['profilename']);
  if (profilename != null) {
    getMenuRestaurantRestaurantlist.profilename = profilename;
  }
  final String? profileurl = jsonConvert.convert<String>(json['profileurl']);
  if (profileurl != null) {
    getMenuRestaurantRestaurantlist.profileurl = profileurl;
  }
  final dynamic restaurantstatus = json['restaurantstatus'];
  if (restaurantstatus != null) {
    getMenuRestaurantRestaurantlist.restaurantstatus = restaurantstatus;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    getMenuRestaurantRestaurantlist.city = city;
  }
  final String? location = jsonConvert.convert<String>(json['location']);
  if (location != null) {
    getMenuRestaurantRestaurantlist.location = location;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getMenuRestaurantRestaurantlist.type = type;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getMenuRestaurantRestaurantlist.status = status;
  }
  return getMenuRestaurantRestaurantlist;
}

Map<String, dynamic> $GetMenuRestaurantRestaurantlistToJson(
    GetMenuRestaurantRestaurantlist entity) {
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

extension GetMenuRestaurantRestaurantlistExtension on GetMenuRestaurantRestaurantlist {
  GetMenuRestaurantRestaurantlist copyWith({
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
    return GetMenuRestaurantRestaurantlist()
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

GetMenuRestaurantDealslist $GetMenuRestaurantDealslistFromJson(
    Map<String, dynamic> json) {
  final GetMenuRestaurantDealslist getMenuRestaurantDealslist = GetMenuRestaurantDealslist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getMenuRestaurantDealslist.id = id;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getMenuRestaurantDealslist.rid = rid;
  }
  final String? rloginid = jsonConvert.convert<String>(json['rloginid']);
  if (rloginid != null) {
    getMenuRestaurantDealslist.rloginid = rloginid;
  }
  final int? foodid = jsonConvert.convert<int>(json['foodid']);
  if (foodid != null) {
    getMenuRestaurantDealslist.foodid = foodid;
  }
  final String? date = jsonConvert.convert<String>(json['date']);
  if (date != null) {
    getMenuRestaurantDealslist.date = date;
  }
  final String? time = jsonConvert.convert<String>(json['time']);
  if (time != null) {
    getMenuRestaurantDealslist.time = time;
  }
  final String? expdate = jsonConvert.convert<String>(json['expdate']);
  if (expdate != null) {
    getMenuRestaurantDealslist.expdate = expdate;
  }
  final String? exptime = jsonConvert.convert<String>(json['exptime']);
  if (exptime != null) {
    getMenuRestaurantDealslist.exptime = exptime;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getMenuRestaurantDealslist.status = status;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getMenuRestaurantDealslist.createddate = createddate;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getMenuRestaurantDealslist.foodname = foodname;
  }
  final String? catgoryid = jsonConvert.convert<String>(json['catgoryid']);
  if (catgoryid != null) {
    getMenuRestaurantDealslist.catgoryid = catgoryid;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getMenuRestaurantDealslist.type = type;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getMenuRestaurantDealslist.price = price;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getMenuRestaurantDealslist.imageurl = imageurl;
  }
  return getMenuRestaurantDealslist;
}

Map<String, dynamic> $GetMenuRestaurantDealslistToJson(
    GetMenuRestaurantDealslist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['rid'] = entity.rid;
  data['rloginid'] = entity.rloginid;
  data['foodid'] = entity.foodid;
  data['date'] = entity.date;
  data['time'] = entity.time;
  data['expdate'] = entity.expdate;
  data['exptime'] = entity.exptime;
  data['status'] = entity.status;
  data['createddate'] = entity.createddate;
  data['foodname'] = entity.foodname;
  data['catgoryid'] = entity.catgoryid;
  data['type'] = entity.type;
  data['price'] = entity.price;
  data['imageurl'] = entity.imageurl;
  return data;
}

extension GetMenuRestaurantDealslistExtension on GetMenuRestaurantDealslist {
  GetMenuRestaurantDealslist copyWith({
    int? id,
    String? rid,
    String? rloginid,
    int? foodid,
    String? date,
    String? time,
    String? expdate,
    String? exptime,
    String? status,
    String? createddate,
    String? foodname,
    String? catgoryid,
    String? type,
    String? price,
    String? imageurl,
  }) {
    return GetMenuRestaurantDealslist()
      ..id = id ?? this.id
      ..rid = rid ?? this.rid
      ..rloginid = rloginid ?? this.rloginid
      ..foodid = foodid ?? this.foodid
      ..date = date ?? this.date
      ..time = time ?? this.time
      ..expdate = expdate ?? this.expdate
      ..exptime = exptime ?? this.exptime
      ..status = status ?? this.status
      ..createddate = createddate ?? this.createddate
      ..foodname = foodname ?? this.foodname
      ..catgoryid = catgoryid ?? this.catgoryid
      ..type = type ?? this.type
      ..price = price ?? this.price
      ..imageurl = imageurl ?? this.imageurl;
  }
}

GetMenuRestaurantCategorylist $GetMenuRestaurantCategorylistFromJson(
    Map<String, dynamic> json) {
  final GetMenuRestaurantCategorylist getMenuRestaurantCategorylist = GetMenuRestaurantCategorylist();
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getMenuRestaurantCategorylist.category = category;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getMenuRestaurantCategorylist.categoryname = categoryname;
  }
  final String? iconurl = jsonConvert.convert<String>(json['iconurl']);
  if (iconurl != null) {
    getMenuRestaurantCategorylist.iconurl = iconurl;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getMenuRestaurantCategorylist.status = status;
  }
  return getMenuRestaurantCategorylist;
}

Map<String, dynamic> $GetMenuRestaurantCategorylistToJson(
    GetMenuRestaurantCategorylist entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['category'] = entity.category;
  data['categoryname'] = entity.categoryname;
  data['iconurl'] = entity.iconurl;
  data['status'] = entity.status;
  return data;
}

extension GetMenuRestaurantCategorylistExtension on GetMenuRestaurantCategorylist {
  GetMenuRestaurantCategorylist copyWith({
    String? category,
    String? categoryname,
    String? iconurl,
    String? status,
  }) {
    return GetMenuRestaurantCategorylist()
      ..category = category ?? this.category
      ..categoryname = categoryname ?? this.categoryname
      ..iconurl = iconurl ?? this.iconurl
      ..status = status ?? this.status;
  }
}

GetMenuRestaurantFoodlist $GetMenuRestaurantFoodlistFromJson(
    Map<String, dynamic> json) {
  final GetMenuRestaurantFoodlist getMenuRestaurantFoodlist = GetMenuRestaurantFoodlist();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    getMenuRestaurantFoodlist.id = id;
  }
  final String? rloginId = jsonConvert.convert<String>(json['rlogin_id']);
  if (rloginId != null) {
    getMenuRestaurantFoodlist.rloginId = rloginId;
  }
  final String? rid = jsonConvert.convert<String>(json['rid']);
  if (rid != null) {
    getMenuRestaurantFoodlist.rid = rid;
  }
  final String? foodname = jsonConvert.convert<String>(json['foodname']);
  if (foodname != null) {
    getMenuRestaurantFoodlist.foodname = foodname;
  }
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    getMenuRestaurantFoodlist.category = category;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    getMenuRestaurantFoodlist.title = title;
  }
  final String? packaging = jsonConvert.convert<String>(json['packaging']);
  if (packaging != null) {
    getMenuRestaurantFoodlist.packaging = packaging;
  }
  final String? gst = jsonConvert.convert<String>(json['gst']);
  if (gst != null) {
    getMenuRestaurantFoodlist.gst = gst;
  }
  final String? total = jsonConvert.convert<String>(json['total']);
  if (total != null) {
    getMenuRestaurantFoodlist.total = total;
  }
  final String? preparationtime = jsonConvert.convert<String>(
      json['preparationtime']);
  if (preparationtime != null) {
    getMenuRestaurantFoodlist.preparationtime = preparationtime;
  }
  final String? imageurl = jsonConvert.convert<String>(json['imageurl']);
  if (imageurl != null) {
    getMenuRestaurantFoodlist.imageurl = imageurl;
  }
  final String? price = jsonConvert.convert<String>(json['price']);
  if (price != null) {
    getMenuRestaurantFoodlist.price = price;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    getMenuRestaurantFoodlist.type = type;
  }
  final String? description = jsonConvert.convert<String>(json['description']);
  if (description != null) {
    getMenuRestaurantFoodlist.description = description;
  }
  final String? status = jsonConvert.convert<String>(json['status']);
  if (status != null) {
    getMenuRestaurantFoodlist.status = status;
  }
  final String? orderstatus = jsonConvert.convert<String>(json['orderstatus']);
  if (orderstatus != null) {
    getMenuRestaurantFoodlist.orderstatus = orderstatus;
  }
  final String? createddate = jsonConvert.convert<String>(json['createddate']);
  if (createddate != null) {
    getMenuRestaurantFoodlist.createddate = createddate;
  }
  final String? categoryname = jsonConvert.convert<String>(
      json['categoryname']);
  if (categoryname != null) {
    getMenuRestaurantFoodlist.categoryname = categoryname;
  }
  final String? iconurl = jsonConvert.convert<String>(json['iconurl']);
  if (iconurl != null) {
    getMenuRestaurantFoodlist.iconurl = iconurl;
  }
  final String? cutprice = jsonConvert.convert<String>(json['cutprice']);
  if (cutprice != null) {
    getMenuRestaurantFoodlist.cutprice = cutprice;
  }
  return getMenuRestaurantFoodlist;
}

Map<String, dynamic> $GetMenuRestaurantFoodlistToJson(
    GetMenuRestaurantFoodlist entity) {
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
  data['categoryname'] = entity.categoryname;
  data['iconurl'] = entity.iconurl;
  data['cutprice'] = entity.cutprice;
  return data;
}

extension GetMenuRestaurantFoodlistExtension on GetMenuRestaurantFoodlist {
  GetMenuRestaurantFoodlist copyWith({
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
    String? categoryname,
    String? iconurl,
    String? cutprice,
  }) {
    return GetMenuRestaurantFoodlist()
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
      ..categoryname = categoryname ?? this.categoryname
      ..iconurl = iconurl ?? this.iconurl
      ..cutprice = cutprice ?? this.cutprice;
  }
}